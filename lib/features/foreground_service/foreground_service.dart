import 'dart:async';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/database/app_database.dart';
import '../../core/database/daos.dart';

enum ServiceStatus { stopped, starting, running, error }

class ForegroundServiceManager {
  bool _isRunning = false;
  static const _channel = MethodChannel('com.smsforward.sms_receiver');

  bool get isRunning => _isRunning;

  final _statusController = StreamController<ServiceStatus>.broadcast();
  Stream<ServiceStatus> get statusStream => _statusController.stream;

  Future<void> start(Ref ref) async {
    if (_isRunning) return;
    _isRunning = true;
    _statusController.add(ServiceStatus.starting);

    try {
      await _channel.invokeMethod('startService');
    } catch (_) {}

    _statusController.add(ServiceStatus.running);
    refreshStats(ref);
  }

  Future<void> stop() async {
    if (!_isRunning) return;
    _isRunning = false;
    try {
      await _channel.invokeMethod('stopService');
    } catch (_) {}
    _statusController.add(ServiceStatus.stopped);
  }

  Future<void> refreshStats(Ref ref) async {
    final db = ref.read(appDatabaseProvider);
    final historyDao = HistoryDao(db);
    final queueDao = ForwardQueueDao(db);

    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day).millisecondsSinceEpoch;
    final all = await historyDao.getAll();
    int received = 0;
    int forwarded = 0;
    for (final h in all) {
      if (h.createdAt < startOfDay) continue;
      received++;
      final status = h.destinationStatus ?? '';
      if (status.contains('sent')) forwarded++;
    }
    final pending = await queueDao.countPending();
    _updateNotification(received, forwarded, pending);
  }

  Future<void> _updateNotification(int received, int forwarded, int pending) async {
    try {
      await _channel.invokeMethod('updateNotification', {
        'received': received,
        'forwarded': forwarded,
        'pending': pending,
      });
    } catch (_) {}
  }

  void dispose() {
    _statusController.close();
  }
}

final foregroundServiceProvider = Provider<ForegroundServiceManager>((ref) {
  final manager = ForegroundServiceManager();
  ref.onDispose(manager.dispose);
  return manager;
});

final serviceStatusProvider = StreamProvider<ServiceStatus>((ref) {
  final manager = ref.watch(foregroundServiceProvider);
  return manager.statusStream;
});
