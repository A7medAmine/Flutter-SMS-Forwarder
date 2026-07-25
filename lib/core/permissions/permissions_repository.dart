import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart' as ph;

enum PermissionStatus {
  granted,
  denied,
  permanentlyDenied,
  restricted,
  notRequested,
}

class PermissionInfo {
  final String label;
  final String description;
  final PermissionStatus status;
  final bool isEssential;

  const PermissionInfo({
    required this.label,
    required this.description,
    required this.status,
    this.isEssential = false,
  });
}

class PermissionsRepository {
  Future<PermissionStatus> _mapStatus(ph.PermissionStatus status) async {
    return switch (status) {
      ph.PermissionStatus.granted => PermissionStatus.granted,
      ph.PermissionStatus.denied => PermissionStatus.denied,
      ph.PermissionStatus.permanentlyDenied => PermissionStatus.permanentlyDenied,
      ph.PermissionStatus.restricted => PermissionStatus.restricted,
      ph.PermissionStatus.limited => PermissionStatus.granted,
      _ => PermissionStatus.notRequested,
    };
  }

  Future<PermissionStatus> getSmsPermission() async {
    final status = await ph.Permission.sms.status;
    return _mapStatus(status);
  }

  Future<PermissionStatus> requestSmsPermission() async {
    final status = await ph.Permission.sms.request();
    return _mapStatus(status);
  }

  Future<PermissionStatus> getNotificationPermission() async {
    final status = await ph.Permission.notification.status;
    return _mapStatus(status);
  }

  Future<PermissionStatus> requestNotificationPermission() async {
    final status = await ph.Permission.notification.request();
    return _mapStatus(status);
  }

  Future<PermissionStatus> getIgnoreBatteryOptimizations() async {
    final status = await ph.Permission.ignoreBatteryOptimizations.status;
    return _mapStatus(status);
  }

  Future<PermissionStatus> requestIgnoreBatteryOptimizations() async {
    final status = await ph.Permission.ignoreBatteryOptimizations.request();
    return _mapStatus(status);
  }

  Future<PermissionStatus> getContactsPermission() async {
    final status = await ph.Permission.contacts.status;
    return _mapStatus(status);
  }

  Future<PermissionStatus> requestContactsPermission() async {
    final status = await ph.Permission.contacts.request();
    return _mapStatus(status);
  }

  Future<List<PermissionInfo>> getAllPermissions() async {
    final sms = await getSmsPermission();
    final notif = await getNotificationPermission();
    final battery = await getIgnoreBatteryOptimizations();

    return [
      PermissionInfo(
        label: 'SMS',
        description: 'Receive and read SMS messages',
        status: sms,
        isEssential: true,
      ),
      PermissionInfo(
        label: 'Notifications',
        description: 'Show foreground service and alerts',
        status: notif,
        isEssential: true,
      ),
      PermissionInfo(
        label: 'Battery Optimization',
        description: 'Prevent system from killing the service',
        status: battery,
        isEssential: true,
      ),
    ];
  }
}

final permissionsRepositoryProvider = Provider<PermissionsRepository>((ref) {
  return PermissionsRepository();
});
