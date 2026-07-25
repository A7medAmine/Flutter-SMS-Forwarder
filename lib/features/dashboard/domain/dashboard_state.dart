import '../../../core/permissions/permissions_repository.dart';

class DashboardState {
  final bool serviceRunning;
  final int todayReceived;
  final int todayForwarded;
  final int pendingQueue;
  final int failed;
  final String? lastSmsSender;
  final String? lastSmsBody;
  final String? lastSmsTime;
  final String lastForwarded;
  final bool internetAvailable;
  final String? simInfo;
  final bool batteryOptimizationGranted;
  final List<PermissionInfo> permissions;

  const DashboardState({
    this.serviceRunning = false,
    this.todayReceived = 0,
    this.todayForwarded = 0,
    this.pendingQueue = 0,
    this.failed = 0,
    this.lastSmsSender,
    this.lastSmsBody,
    this.lastSmsTime,
    this.lastForwarded = '—',
    this.internetAvailable = false,
    this.simInfo,
    this.batteryOptimizationGranted = false,
    this.permissions = const [],
  });

  DashboardState copyWith({
    bool? serviceRunning,
    int? todayReceived,
    int? todayForwarded,
    int? pendingQueue,
    int? failed,
    String? lastSmsSender,
    String? lastSmsBody,
    String? lastSmsTime,
    String? lastForwarded,
    bool? internetAvailable,
    String? simInfo,
    bool? batteryOptimizationGranted,
    List<PermissionInfo>? permissions,
  }) {
    return DashboardState(
      serviceRunning: serviceRunning ?? this.serviceRunning,
      todayReceived: todayReceived ?? this.todayReceived,
      todayForwarded: todayForwarded ?? this.todayForwarded,
      pendingQueue: pendingQueue ?? this.pendingQueue,
      failed: failed ?? this.failed,
      lastSmsSender: lastSmsSender ?? this.lastSmsSender,
      lastSmsBody: lastSmsBody ?? this.lastSmsBody,
      lastSmsTime: lastSmsTime ?? this.lastSmsTime,
      lastForwarded: lastForwarded ?? this.lastForwarded,
      internetAvailable: internetAvailable ?? this.internetAvailable,
      simInfo: simInfo ?? this.simInfo,
      batteryOptimizationGranted:
          batteryOptimizationGranted ?? this.batteryOptimizationGranted,
      permissions: permissions ?? this.permissions,
    );
  }
}
