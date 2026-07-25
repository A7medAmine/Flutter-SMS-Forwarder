import 'dart:async';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/daos.dart';
import '../../../core/di/providers.dart';
import '../../forwarding/domain/forward_payload.dart';
import '../../forwarding/domain/forwarder.dart';

class QueueService {
  final Ref _ref;
  Timer? _connectivityTimer;
  bool _isProcessing = false;

  QueueService(this._ref);

  void start() {
    _connectivityTimer?.cancel();
    _connectivityTimer = Timer.periodic(const Duration(seconds: 30), (_) => _checkAndProcess());
    _checkAndProcess();
  }

  void stop() {
    _connectivityTimer?.cancel();
    _connectivityTimer = null;
  }

  Future<void> _checkAndProcess() async {
    if (_isProcessing) return;
    final connectivity = await Connectivity().checkConnectivity();
    final online = connectivity.any((r) => r == ConnectivityResult.mobile || r == ConnectivityResult.wifi);
    if (online) await _processQueue();
  }

  Future<void> enqueue({
    required int historyId,
    required String method,
    required String payloadBody,
  }) async {
    final db = _ref.read(appDatabaseProvider);
    final queueDao = ForwardQueueDao(db);
    final logsDao = LogsDao(db);

    await queueDao.insert(ForwardQueueCompanion.insert(
      smsReference: historyId,
      destinationMethod: method,
      payloadData: payloadBody,
      queueStatus: 'pending',
      createdAt: DateTime.now().millisecondsSinceEpoch,
    ));

    await logsDao.insert(EventLogsCompanion.insert(
      logLevel: 'info',
      logCategory: 'retry',
      logMessage: 'Queued $method forward for history #$historyId (offline)',
      createdAt: DateTime.now().millisecondsSinceEpoch,
    ));
  }

  Future<void> _processQueue() async {
    _isProcessing = true;
    try {
      final db = _ref.read(appDatabaseProvider);
      final queueDao = ForwardQueueDao(db);
      final logsDao = LogsDao(db);
      final settingsDao = SettingsDao(db);

      final maxRetriesStr = await settingsDao.get('max_retry_count');
      final maxRetries = int.tryParse(maxRetriesStr ?? '') ?? 5;
      final retryIntervalStr = await settingsDao.get('retry_interval_minutes');
      final retryInterval = int.tryParse(retryIntervalStr ?? '') ?? 15;

      final pending = await queueDao.getPending();
      for (final item in pending) {
        if (item.retryCount >= maxRetries) {
          await queueDao.updateStatus(ForwardQueueCompanion(
            id: Value(item.id),
            smsReference: Value(item.smsReference),
            destinationMethod: Value(item.destinationMethod),
            payloadData: Value(item.payloadData),
            queueStatus: const Value('failed'),
            retryCount: Value(item.retryCount),
            nextRetryAt: Value.absent(),
            createdAt: Value(item.createdAt),
          ));
          continue;
        }

        final forwarder = _getForwarder(item.destinationMethod);
        if (forwarder == null) continue;

        try {
          final payload = ForwardPayload(
            contactName: '',
            senderNumber: '',
            body: item.payloadData,
            receivedAt: DateTime.now(),
            simSlot: null,
            historyId: item.smsReference,
          );

          final result = await forwarder.send(payload);

          if (result.success) {
            await queueDao.updateStatus(ForwardQueueCompanion(
              id: Value(item.id),
              smsReference: Value(item.smsReference),
              destinationMethod: Value(item.destinationMethod),
              payloadData: Value(item.payloadData),
              queueStatus: const Value('sent'),
              retryCount: Value(item.retryCount + 1),
              nextRetryAt: Value.absent(),
              createdAt: Value(item.createdAt),
            ));
            await logsDao.insert(EventLogsCompanion.insert(
              logLevel: 'info',
              logCategory: 'retry',
              logMessage: 'Retry succeeded for ${item.destinationMethod} (history #${item.smsReference})',
              createdAt: DateTime.now().millisecondsSinceEpoch,
            ));
            await _updateHistoryStatus(db, item.smsReference, item.destinationMethod, 'sent', null);
          } else {
            await _handleRetryFailure(queueDao, logsDao, settingsDao, item, maxRetries, retryInterval, result.errorMessage);
          }
        } catch (e) {
          await _handleRetryFailure(queueDao, logsDao, settingsDao, item, maxRetries, retryInterval, e.toString());
        }
      }
    } finally {
      _isProcessing = false;
    }
  }

  Future<void> _handleRetryFailure(
    ForwardQueueDao queueDao,
    LogsDao logsDao,
    SettingsDao settingsDao,
    ForwardQueueData item,
    int maxRetries,
    int retryInterval,
    String? error,
  ) async {
    final localDb = _ref.read(appDatabaseProvider);
    final newRetryCount = item.retryCount + 1;
    if (newRetryCount >= maxRetries) {
      await queueDao.updateStatus(ForwardQueueCompanion(
        id: Value(item.id),
        smsReference: Value(item.smsReference),
        destinationMethod: Value(item.destinationMethod),
        payloadData: Value(item.payloadData),
        queueStatus: const Value('failed'),
        retryCount: Value(newRetryCount),
        nextRetryAt: Value.absent(),
        createdAt: Value(item.createdAt),
      ));
      await _updateHistoryStatus(localDb, item.smsReference, item.destinationMethod, 'failed', error);
    } else {
      final nextRetry = DateTime.now().add(Duration(minutes: retryInterval));
      await queueDao.updateStatus(ForwardQueueCompanion(
        id: Value(item.id),
        smsReference: Value(item.smsReference),
        destinationMethod: Value(item.destinationMethod),
        payloadData: Value(item.payloadData),
        queueStatus: const Value('pending'),
        retryCount: Value(newRetryCount),
        nextRetryAt: Value(nextRetry.millisecondsSinceEpoch),
        createdAt: Value(item.createdAt),
      ));
    }
    await logsDao.insert(EventLogsCompanion.insert(
      logLevel: 'warning',
      logCategory: 'retry',
      logMessage: 'Retry $newRetryCount/$maxRetries failed for ${item.destinationMethod}: $error',
      createdAt: DateTime.now().millisecondsSinceEpoch,
    ));
  }

  Future<void> _updateHistoryStatus(AppDatabase db, int historyId, String method, String status, String? error) async {
    final historyDao = HistoryDao(db);
    final existing = await historyDao.getById(historyId);
    if (existing == null) return;

    final attempted = existing.destinationsAttempted ?? '';
    final statuses = existing.destinationStatus ?? '';
    final errors = existing.destinationErrors ?? '';

    final methods = attempted.isEmpty ? [method] : attempted.split(',');
    final statusList = statuses.isEmpty ? [status] : statuses.split(',');
    final errorList = errors.isEmpty ? [error ?? ''] : errors.split(' | ');

    // Update the specific method's status
    for (int i = 0; i < methods.length; i++) {
      if (methods[i] == method) {
        statusList[i] = status;
        errorList[i] = error ?? '';
        break;
      }
    }

    await historyDao.insert(MessageHistoryCompanion(
      id: Value(historyId),
      destinationStatus: Value(statusList.join(',')),
      destinationErrors: Value(errorList.join(' | ')),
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

  Forwarder? _getForwarder(String method) {
    switch (method) {
      case 'sms': return _ref.read(smsForwarderProvider);
      case 'telegram': return _ref.read(telegramForwarderProvider);
      case 'email': return _ref.read(emailForwarderProvider);
      default: return null;
    }
  }
}

final queueServiceProvider = Provider<QueueService>((ref) => QueueService(ref));
