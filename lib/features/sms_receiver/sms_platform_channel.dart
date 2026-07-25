import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'sms_receiver.dart';

const _channel = MethodChannel('com.smsforward.sms_receiver');

class SmsPlatformChannel {
  final Ref _ref;

  SmsPlatformChannel(this._ref) {
    _channel.setMethodCallHandler(_handleMethodCall);
  }

  Future<dynamic> _handleMethodCall(MethodCall call) async {
    if (call.method == 'onSmsReceived') {
      final args = call.arguments as Map<String, dynamic>;
      final sender = args['sender'] as String? ?? '';
      final body = args['body'] as String? ?? '';
      final simSlot = args['simSlot'] as String?;
      final timestamp = (args['timestamp'] as num?)?.toInt() ?? 0;

      final receiver = SmsReceiver(_ref);
      receiver.onSmsReceived(
        sender: sender,
        body: body,
        simSlot: simSlot,
        receivedAt: DateTime.fromMillisecondsSinceEpoch(timestamp),
      );
    }
    return null;
  }

  Future<bool> startService() async {
    try {
      return await _channel.invokeMethod('startService') ?? false;
    } on MissingPluginException {
      return false;
    }
  }

  Future<bool> stopService() async {
    try {
      return await _channel.invokeMethod('stopService') ?? false;
    } on MissingPluginException {
      return false;
    }
  }

  Future<bool> isServiceRunning() async {
    try {
      return await _channel.invokeMethod('isServiceRunning') ?? false;
    } on MissingPluginException {
      return false;
    }
  }

  void dispose() {
    _channel.setMethodCallHandler(null);
  }
}

final smsPlatformChannelProvider = Provider<SmsPlatformChannel>((ref) {
  final channel = SmsPlatformChannel(ref);
  ref.onDispose(channel.dispose);
  return channel;
});
