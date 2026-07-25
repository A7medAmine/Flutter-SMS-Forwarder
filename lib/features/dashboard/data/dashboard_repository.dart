import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/daos.dart';
import '../../../core/permissions/permissions_repository.dart';
import '../../../features/foreground_service/foreground_service.dart';
import '../domain/dashboard_state.dart';

class DashboardRepository {
  final Ref _ref;

  DashboardRepository(this._ref);

  Future<DashboardState> load() async {
    final db = _ref.read(appDatabaseProvider);
    final historyDao = HistoryDao(db);
    final queueDao = ForwardQueueDao(db);
    final permissionsRepo = _ref.read(permissionsRepositoryProvider);
    final serviceManager = _ref.read(foregroundServiceProvider);

    final todayReceived = await historyDao.countToday();
    final pendingQueue = await queueDao.countPending();
    final lastSms = await historyDao.lastReceived();

    final connectivity = await Connectivity().checkConnectivity();
    final internetAvailable =
        connectivity.any((r) => r == ConnectivityResult.mobile || r == ConnectivityResult.wifi);

    // TODO(phase-2): detect SIM info via platform channel
    final simInfo = 'SIM 1 (default)';

    final permissions = await permissionsRepo.getAllPermissions();
    final batteryOpt = permissions
        .where((p) => p.label == 'Battery Optimization')
        .firstOrNull?.status;

    return DashboardState(
      serviceRunning: serviceManager.isRunning,
      todayReceived: todayReceived,
      todayForwarded: 0,
      pendingQueue: pendingQueue,
      failed: 0,
      lastSmsSender: lastSms?.senderNumber,
      lastSmsBody: lastSms?.messageBody,
      lastSmsTime: lastSms != null
          ? DateTime.fromMillisecondsSinceEpoch(lastSms.createdAt).toString()
          : null,
      internetAvailable: internetAvailable,
      simInfo: simInfo,
      batteryOptimizationGranted:
          batteryOpt == PermissionStatus.granted,
      permissions: permissions,
    );
  }

  Future<void> toggleService() async {
    final serviceManager = _ref.read(foregroundServiceProvider);
    if (serviceManager.isRunning) {
      await serviceManager.stop();
    } else {
      await serviceManager.start(_ref);
    }
  }

  Future<void> requestBatteryOptimization() async {
    final permissionsRepo = _ref.read(permissionsRepositoryProvider);
    await permissionsRepo.requestIgnoreBatteryOptimizations();
  }
}

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepository(ref);
});
