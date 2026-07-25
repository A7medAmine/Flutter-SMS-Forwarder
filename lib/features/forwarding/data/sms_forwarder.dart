import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/foundation.dart';
import '../domain/forwarder.dart';
import '../domain/forward_payload.dart';
import '../../../core/database/daos.dart';
import '../../../core/database/app_database.dart';
import '../../../core/platform/platform_bridge.dart';

class SmsForwarder extends Forwarder {
  final Ref _ref;

  SmsForwarder(this._ref) : super('sms');

  @override
  Future<ForwardResult> send(ForwardPayload payload) async {
    try {
      final phones = await _getDestinationNumbers();
      if (phones.isEmpty) {
        return const ForwardResult(
          method: 'sms', success: false, errorMessage: 'No destination numbers configured');
      }

      var allSent = true;
      String? lastError;
      for (final phone in phones) {
        try {
          await PlatformBridge.sendSms(phone, payload.body);
        } catch (e) {
          allSent = false;
          lastError = e.toString();
          debugPrint('SMS send to $phone failed: $e');
        }
      }

      return ForwardResult(
        method: 'sms',
        success: allSent,
        errorMessage: allSent ? null : lastError,
        destinationNumber: phones.join(', '),
      );
    } catch (e) {
      return ForwardResult(method: 'sms', success: false, errorMessage: e.toString());
    }
  }

  Future<List<String>> _getDestinationNumbers() async {
    final db = _ref.read(appDatabaseProvider);
    final dao = SettingsDao(db);
    final raw = await dao.get('sms_destination_numbers');
    if (raw == null || raw.isEmpty) return [];
    return raw.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
  }
}

class SmsSettingsNotifier extends ChangeNotifier {
  final Ref _ref;
  List<String> _numbers = [];
  bool _isLoading = false;

  SmsSettingsNotifier(this._ref);

  List<String> get numbers => _numbers;
  bool get isLoading => _isLoading;

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();
    try {
      final db = _ref.read(appDatabaseProvider);
      final dao = SettingsDao(db);
      final raw = await dao.get('sms_destination_numbers');
      _numbers = raw != null && raw.isNotEmpty
          ? raw.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList()
          : [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addNumber(String number) async {
    _numbers.add(number.trim());
    await _save();
  }

  Future<void> removeNumber(int index) async {
    _numbers.removeAt(index);
    await _save();
  }

  Future<void> _save() async {
    final db = _ref.read(appDatabaseProvider);
    final dao = SettingsDao(db);
    await dao.set('sms_destination_numbers', _numbers.join(','));
    notifyListeners();
  }
}

final smsSettingsProvider = ChangeNotifierProvider<SmsSettingsNotifier>((ref) {
  return SmsSettingsNotifier(ref);
});
