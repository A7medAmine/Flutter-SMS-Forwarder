import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/database/app_database.dart';
import '../../core/database/daos.dart';

enum ServiceStatus { stopped, starting, running, error }

class ForegroundServiceManager {
  bool _isRunning = false;

  bool get isRunning => _isRunning;

  final _statusController = StreamController<ServiceStatus>.broadcast();
  Stream<ServiceStatus> get statusStream => _statusController.stream;

  Future<void> start(Ref ref) async {
    if (_isRunning) return;
    _isRunning = true;
    _statusController.add(ServiceStatus.starting);

    // TODO(phase-2): start actual platform foreground service
    // This will use flutter_background_service or native platform channels
    // to start a persistent foreground service that survives swipe-away.

    _statusController.add(ServiceStatus.running);
  }

  Future<void> stop() async {
    if (!_isRunning) return;
    _isRunning = false;
    // TODO(phase-2): stop platform foreground service
    _statusController.add(ServiceStatus.stopped);
  }

  Future<void> refreshStats(Ref ref) async {
    final db = ref.read(appDatabaseProvider);
    final historyDao = HistoryDao(db);
    final queueDao = ForwardQueueDao(db);

    // TODO(phase-2): update stats from database
    await historyDao.countToday();
    await queueDao.countPending();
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
