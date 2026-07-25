import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/database/app_database.dart';
import '../../core/database/daos.dart';
import '../rules/domain/rule_engine.dart';

class SmsReceiver {
  final Ref _ref;

  SmsReceiver(this._ref);

  void onSmsReceived({
    required String sender,
    required String body,
    required String? simSlot,
    required DateTime receivedAt,
  }) async {
    final db = _ref.read(appDatabaseProvider);
    final historyDao = HistoryDao(db);
    final logsDao = LogsDao(db);
    final contactsDao = ContactsDao(db);
    final ruleEngine = RuleEngine(_ref);

    final now = DateTime.now();

    final contacts = await contactsDao.getAll();
    String? contactName;
    for (final c in contacts) {
      if (sender.contains(c.phoneNumber) || c.phoneNumber.contains(sender)) {
        contactName = c.contactName;
        break;
      }
    }

    final historyId = await historyDao.insert(
      MessageHistoryCompanion.insert(
        contactName: contactName != null ? Value(contactName) : const Value.absent(),
        senderNumber: sender,
        messageBody: body,
        receivedAt: receivedAt.millisecondsSinceEpoch,
        createdAt: now.millisecondsSinceEpoch,
      ),
    );

    await logsDao.insert(
      EventLogsCompanion.insert(
        logLevel: 'info',
        logCategory: 'sms',
        logMessage: 'SMS received from $sender: ${body.length} chars',
        createdAt: now.millisecondsSinceEpoch,
      ),
    );

    await ruleEngine.process(
      sender: sender,
      body: body,
      simSlot: simSlot,
      receivedAt: receivedAt,
      contactName: contactName,
      historyId: historyId,
    );
  }
}
