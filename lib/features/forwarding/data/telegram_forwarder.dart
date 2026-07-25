import 'dart:convert';
import 'dart:developer' as developer;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../domain/forwarder.dart';
import '../domain/forward_payload.dart';
import '../../../core/database/daos.dart';
import '../../../core/database/app_database.dart';

class TelegramForwarder extends Forwarder {
  final Ref _ref;

  TelegramForwarder(this._ref) : super('telegram');

  @override
  Future<ForwardResult> send(ForwardPayload payload) async {
    try {
      final token = await _getBotToken();
      if (token == null || token.isEmpty) {
        return const ForwardResult(
          method: 'telegram', success: false, errorMessage: 'Bot token not configured');
      }

      final chatId = await _getChatId();
      if (chatId == null || chatId.isEmpty) {
        return const ForwardResult(
          method: 'telegram', success: false, errorMessage: 'Chat ID not configured');
      }

      final parseMode = await _getParseMode();
      final url = Uri.parse('https://api.telegram.org/bot$token/sendMessage');

      final body = <String, String>{
        'chat_id': chatId,
        'text': payload.body,
      };
      if (parseMode != null && parseMode.isNotEmpty) {
        body['parse_mode'] = parseMode;
      }

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        return ForwardResult(
          method: 'telegram', success: true, destinationNumber: chatId);
      } else {
        final msg = jsonDecode(response.body);
        final desc = msg['description'] ?? 'HTTP ${response.statusCode}';
        return ForwardResult(
          method: 'telegram', success: false, errorMessage: desc.toString());
      }
    } catch (e) {
      developer.log('Telegram send error: $e', name: 'TelegramForwarder');
      return ForwardResult(method: 'telegram', success: false, errorMessage: e.toString());
    }
  }

  Future<String?> _getBotToken() async {
    final db = _ref.read(appDatabaseProvider);
    final dao = SettingsDao(db);
    return dao.get('telegram_bot_token');
  }

  Future<String?> _getChatId() async {
    final db = _ref.read(appDatabaseProvider);
    final dao = SettingsDao(db);
    return dao.get('telegram_chat_id');
  }

  Future<String?> _getParseMode() async {
    final db = _ref.read(appDatabaseProvider);
    final dao = SettingsDao(db);
    return dao.get('telegram_parse_mode');
  }
}
