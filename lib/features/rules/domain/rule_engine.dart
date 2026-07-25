import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/daos.dart';
import '../../forwarding/domain/forward_payload.dart';
import '../../forwarding/domain/forwarder.dart';
import '../../forwarding/data/sms_forwarder.dart';
import '../../forwarding/data/telegram_forwarder.dart';
import '../../forwarding/data/email_forwarder.dart';
import 'otp_detector.dart';
import 'template_renderer.dart';

enum RuleMode {
  forwardAll,
  onlyContacts,
  ignoreContacts,
  otpOnly,
  keywords,
  regex;

  static RuleMode fromString(String s) {
    return RuleMode.values.firstWhere(
      (e) => e.name == s,
      orElse: () => RuleMode.forwardAll,
    );
  }
}

class RuleMatchResult {
  final Rule? matchedRule;
  final bool matched;

  const RuleMatchResult({this.matchedRule, required this.matched});
}

class RuleEngine {
  final Ref _ref;

  RuleEngine(this._ref);

  Future<RuleMatchResult> process({
    required String sender,
    required String body,
    required String? simSlot,
    required DateTime receivedAt,
    required String? contactName,
    required int historyId,
  }) async {
    final db = _ref.read(appDatabaseProvider);
    final rulesDao = RulesDao(db);
    final logsDao = LogsDao(db);

    final enabledRules = await rulesDao.getEnabled();

    for (final rule in enabledRules) {
      if (_matches(rule, sender, body, simSlot, receivedAt)) {
        await _updateHistoryMatch(db, historyId, rule.id);

        await logsDao.insert(EventLogsCompanion.insert(
          logLevel: 'info',
          logCategory: 'filter',
          logMessage: 'Rule "${rule.ruleName}" matched for SMS from $sender',
          createdAt: DateTime.now().millisecondsSinceEpoch,
        ));

        await _forward(rule, sender, body, simSlot, receivedAt, contactName, historyId);

        return RuleMatchResult(matchedRule: rule, matched: true);
      }
    }

    await _updateHistoryFiltered(db, historyId);
    await logsDao.insert(EventLogsCompanion.insert(
      logLevel: 'info',
      logCategory: 'filter',
      logMessage: 'No rule matched for SMS from $sender',
      createdAt: DateTime.now().millisecondsSinceEpoch,
    ));

    return const RuleMatchResult(matched: false);
  }

  bool _matches(Rule rule, String sender, String body, String? simSlot, DateTime receivedAt) {
    final mode = RuleMode.fromString(rule.mode);

    if (rule.allowedSim != null && rule.allowedSim!.isNotEmpty) {
      final allowedSims = rule.allowedSim!.split(',').map((s) => s.trim()).toList();
      if (simSlot != null && !allowedSims.contains(simSlot)) {
        return false;
      }
    }

    if (rule.timeStart != null && rule.timeStart!.isNotEmpty &&
        rule.timeEnd != null && rule.timeEnd!.isNotEmpty) {
      final nowMinutes = receivedAt.hour * 60 + receivedAt.minute;
      final startParts = rule.timeStart!.split(':');
      final endParts = rule.timeEnd!.split(':');
      if (startParts.length >= 2 && endParts.length >= 2) {
        final startMin = int.parse(startParts[0]) * 60 + int.parse(startParts[1]);
        final endMin = int.parse(endParts[0]) * 60 + int.parse(endParts[1]);
        if (nowMinutes < startMin || nowMinutes > endMin) {
          return false;
        }
      }
    }

    if (rule.weekdays != null && rule.weekdays!.isNotEmpty) {
      final dayNames = ['mon', 'tue', 'wed', 'thu', 'fri', 'sat', 'sun'];
      final today = dayNames[receivedAt.weekday - 1];
      final allowed = rule.weekdays!.split(',').map((d) => d.trim().toLowerCase()).toList();
      if (!allowed.contains(today)) {
        return false;
      }
    }

    switch (mode) {
      case RuleMode.forwardAll:
        return true;

      case RuleMode.onlyContacts:
        if (rule.contactList == null || rule.contactList!.isEmpty) return false;
        final contacts = rule.contactList!.split(',').map((c) => c.trim()).toList();
        return contacts.any((c) => sender.contains(c) || c.contains(sender));

      case RuleMode.ignoreContacts:
        if (rule.contactList == null || rule.contactList!.isEmpty) return true;
        final contacts = rule.contactList!.split(',').map((c) => c.trim()).toList();
        return !contacts.any((c) => sender.contains(c) || c.contains(sender));

      case RuleMode.otpOnly:
        final digitLengths = rule.otpDigitLengths != null && rule.otpDigitLengths!.isNotEmpty
            ? rule.otpDigitLengths!.split(',').map((s) => int.tryParse(s.trim()) ?? 6).toList()
            : null;
        final detector = OtpDetector(digitLengths: digitLengths, requireBoth: true);
        return detector.isOtp(body);

      case RuleMode.keywords:
        if (rule.keywords == null || rule.keywords!.isEmpty) return false;
        final lower = body.toLowerCase();
        final keywords = rule.keywords!.split(',').map((k) => k.trim().toLowerCase()).toList();
        return keywords.any((kw) => lower.contains(kw));

      case RuleMode.regex:
        if (rule.regexPattern == null || rule.regexPattern!.isEmpty) return false;
        try {
          final regex = RegExp(rule.regexPattern!);
          return regex.hasMatch(body);
        } catch (_) {
          return false;
        }
    }
  }

  Future<void> _forward(
    Rule rule,
    String sender,
    String body,
    String? simSlot,
    DateTime receivedAt,
    String? contactName,
    int historyId,
  ) async {
    final db = _ref.read(appDatabaseProvider);
    final logsDao = LogsDao(db);
    final forwardQueueDao = ForwardQueueDao(db);

    final destinations = rule.destinationMethods;
    if (destinations == 0) return;

    final renderer = TemplateRenderer();
    String renderedBody = body;
    final templatesDao = TemplatesDao(db);
    if (rule.selectedTemplateId != null) {
      final templates = await templatesDao.getAll();
      final template = templates.where((t) => t.id == rule.selectedTemplateId).firstOrNull;
      if (template != null) {
        renderedBody = renderer.renderFromTemplate(
          template: template,
          contactName: contactName ?? sender,
          number: sender,
          message: body,
          sim: simSlot ?? 'Default',
          ruleId: rule.id,
          ruleName: rule.ruleName,
          dateTime: receivedAt,
        );
      }
    }

    final destinationMethods = <String, Forwarder>{};

    if (destinations & 1 != 0) {
      destinationMethods['sms'] = SmsForwarder();
    }
    if (destinations & 2 != 0) {
      destinationMethods['telegram'] = TelegramForwarder();
    }
    if (destinations & 4 != 0) {
      destinationMethods['email'] = EmailForwarder();
    }

    final attempted = <String>[];
    final statuses = <String>[];

    for (final entry in destinationMethods.entries) {
      final method = entry.key;
      final forwarder = entry.value;
      attempted.add(method);

      final payload = ForwardPayload(
        contactName: contactName ?? sender,
        senderNumber: sender,
        body: renderedBody,
        receivedAt: receivedAt,
        simSlot: simSlot,
        historyId: historyId,
      );

      try {
        final result = await forwarder.send(payload);
        statuses.add(result.name);
      } on UnimplementedError {
        statuses.add('pending');
        await logsDao.insert(EventLogsCompanion.insert(
          logLevel: 'warning',
          logCategory: 'forward',
          logMessage: 'forwarder not yet implemented (Phase 3): $method',
          createdAt: DateTime.now().millisecondsSinceEpoch,
        ));
        await forwardQueueDao.insert(ForwardQueueCompanion.insert(
          smsReference: historyId,
          destinationMethod: method,
          payloadData: renderedBody,
          queueStatus: 'pending',
          createdAt: DateTime.now().millisecondsSinceEpoch,
        ));
      } catch (e) {
        statuses.add('failed');
        await logsDao.insert(EventLogsCompanion.insert(
          logLevel: 'error',
          logCategory: 'forward',
          logMessage: 'Forward error for $method: $e',
          createdAt: DateTime.now().millisecondsSinceEpoch,
        ));
      }
    }

    await _updateHistoryForwarded(db, historyId, attempted.join(','), statuses.join(','));
  }

  Future<void> _updateHistoryMatch(AppDatabase db, int historyId, int ruleId) async {
    final historyDao = HistoryDao(db);
    final existing = await historyDao.getById(historyId);
    if (existing != null) {
      await historyDao.insert(MessageHistoryCompanion(
        id: Value(historyId),
        matchedRuleId: Value(ruleId),
        historyStatus: const Value('matched'),
        contactName: existing.contactName != null ? Value(existing.contactName!) : const Value.absent(),
        senderNumber: Value(existing.senderNumber),
        simSlot: existing.simSlot != null ? Value(existing.simSlot!) : const Value.absent(),
        messageBody: Value(existing.messageBody),
        receivedAt: Value(existing.receivedAt),
        destinationsAttempted: existing.destinationsAttempted != null ? Value(existing.destinationsAttempted!) : const Value.absent(),
        destinationStatus: existing.destinationStatus != null ? Value(existing.destinationStatus!) : const Value.absent(),
        retryCount: Value(existing.retryCount),
        createdAt: Value(existing.createdAt),
      ));
    }
  }

  Future<void> _updateHistoryFiltered(AppDatabase db, int historyId) async {
    final historyDao = HistoryDao(db);
    final existing = await historyDao.getById(historyId);
    if (existing != null) {
      await historyDao.insert(MessageHistoryCompanion(
        id: Value(historyId),
        historyStatus: const Value('filtered'),
        contactName: existing.contactName != null ? Value(existing.contactName!) : const Value.absent(),
        senderNumber: Value(existing.senderNumber),
        simSlot: existing.simSlot != null ? Value(existing.simSlot!) : const Value.absent(),
        messageBody: Value(existing.messageBody),
        receivedAt: Value(existing.receivedAt),
        matchedRuleId: existing.matchedRuleId != null ? Value(existing.matchedRuleId!) : const Value.absent(),
        destinationsAttempted: existing.destinationsAttempted != null ? Value(existing.destinationsAttempted!) : const Value.absent(),
        destinationStatus: existing.destinationStatus != null ? Value(existing.destinationStatus!) : const Value.absent(),
        retryCount: Value(existing.retryCount),
        createdAt: Value(existing.createdAt),
      ));
    }
  }

  Future<void> _updateHistoryForwarded(
    AppDatabase db,
    int historyId,
    String destinationsAttempted,
    String destinationStatus,
  ) async {
    final historyDao = HistoryDao(db);
    final existing = await historyDao.getById(historyId);
    if (existing != null) {
      await historyDao.insert(MessageHistoryCompanion(
        id: Value(historyId),
        destinationsAttempted: Value(destinationsAttempted),
        destinationStatus: Value(destinationStatus),
        historyStatus: const Value('forwarded'),
        contactName: existing.contactName != null ? Value(existing.contactName!) : const Value.absent(),
        senderNumber: Value(existing.senderNumber),
        simSlot: existing.simSlot != null ? Value(existing.simSlot!) : const Value.absent(),
        messageBody: Value(existing.messageBody),
        receivedAt: Value(existing.receivedAt),
        matchedRuleId: existing.matchedRuleId != null ? Value(existing.matchedRuleId!) : const Value.absent(),
        retryCount: Value(existing.retryCount),
        createdAt: Value(existing.createdAt),
      ));
    }
  }
}
