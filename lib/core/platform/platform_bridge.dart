import 'package:flutter/services.dart';

class PlatformBridge {
  static const _smsChannel = MethodChannel('com.smsforward.sms_sender');

  static Future<bool> sendSms(String phone, String message) async {
    try {
      final result = await _smsChannel.invokeMethod<bool>('sendSms', {
        'phone': phone,
        'message': message,
      });
      return result ?? false;
    } on MissingPluginException {
      throw Exception('SMS sending not available on this platform');
    }
  }
}
