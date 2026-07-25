import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/daos.dart';
import '../../../core/database/app_database.dart';
import '../../../core/di/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../forwarding/domain/forward_payload.dart';

class TelegramSettingsScreen extends ConsumerStatefulWidget {
  const TelegramSettingsScreen({super.key});

  @override
  ConsumerState<TelegramSettingsScreen> createState() => _TelegramSettingsScreenState();
}

class _TelegramSettingsScreenState extends ConsumerState<TelegramSettingsScreen> {
  final _tokenController = TextEditingController();
  final _chatIdController = TextEditingController();
  String _parseMode = 'None';
  bool _isSaving = false;
  bool _isTesting = false;
  String? _testResult;
  bool _loaded = false;

  @override
  void dispose() {
    _tokenController.dispose();
    _chatIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) _loadSettings();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Telegram Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionHeader('Bot Configuration'),
          const SizedBox(height: 8),
          TextField(
            controller: _tokenController,
            decoration: const InputDecoration(
              labelText: 'Bot Token',
              hintText: '1234567890:ABCdefGHIjklMNOpqrsTUVwxyz',
              helperText: 'Token from @BotFather',
              prefixIcon: Icon(Icons.key),
            ),
            obscureText: true,
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _chatIdController,
            decoration: const InputDecoration(
              labelText: 'Chat ID',
              hintText: '-1001234567890',
              helperText: 'Numeric chat/group/channel ID',
              prefixIcon: Icon(Icons.chat),
            ),
          ),
          const SizedBox(height: 16),
          _sectionHeader('Message Format'),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: _parseMode,
            decoration: const InputDecoration(
              labelText: 'Parse Mode',
              prefixIcon: Icon(Icons.format_bold),
            ),
            items: const [
              DropdownMenuItem(value: 'None', child: Text('None (plain text)')),
              DropdownMenuItem(value: 'Markdown', child: Text('Markdown')),
              DropdownMenuItem(value: 'HTML', child: Text('HTML')),
            ],
            onChanged: (v) {
              if (v != null) setState(() => _parseMode = v);
            },
          ),
          const SizedBox(height: 24),
          _sectionHeader('Test Connection'),
          const SizedBox(height: 8),
          if (_testResult != null)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _testResult!.startsWith('OK')
                    ? const Color(0xFFE6F4EA)
                    : const Color(0xFFFCE8E6),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    _testResult!.startsWith('OK') ? Icons.check_circle : Icons.error,
                    color: _testResult!.startsWith('OK') ? AppColors.success : AppColors.error,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(_testResult!, style: AppTypography.bodyMd),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _isTesting ? null : _testConnection,
              icon: _isTesting
                  ? const SizedBox(
                      width: 18, height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.send),
              label: Text(_isTesting ? 'Sending…' : 'Send Test Message'),
            ),
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: FilledButton.tonalIcon(
              onPressed: _isSaving ? null : _saveSettings,
              icon: const Icon(Icons.save),
              label: Text(_isSaving ? 'Saving…' : 'Save Settings'),
            ),
          ),
        ],
      ),
    );
  }

  void _loadSettings() async {
    final db = ref.read(appDatabaseProvider);
    final dao = SettingsDao(db);
    final token = await dao.get('telegram_bot_token');
    final chatId = await dao.get('telegram_chat_id');
    final parseMode = await dao.get('telegram_parse_mode');
    setState(() {
      _tokenController.text = token ?? '';
      _chatIdController.text = chatId ?? '';
      _parseMode = parseMode ?? 'None';
      _loaded = true;
    });
  }

  Future<void> _saveSettings() async {
    setState(() => _isSaving = true);
    try {
      final db = ref.read(appDatabaseProvider);
      final dao = SettingsDao(db);
      await dao.set('telegram_bot_token', _tokenController.text.trim());
      await dao.set('telegram_chat_id', _chatIdController.text.trim());
      await dao.set('telegram_parse_mode', _parseMode);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Settings saved')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _testConnection() async {
    setState(() {
      _isTesting = true;
      _testResult = null;
    });
    try {
      final db = ref.read(appDatabaseProvider);
      final dao = SettingsDao(db);
      await dao.set('telegram_bot_token', _tokenController.text.trim());
      await dao.set('telegram_chat_id', _chatIdController.text.trim());
      await dao.set('telegram_parse_mode', _parseMode);

      final forwarder = ref.read(telegramForwarderProvider);
      final result = await forwarder.send(ForwardPayload(
        contactName: 'Test',
        senderNumber: '0000000000',
        body: 'This is a test message from SMS Forward Pro.',
        receivedAt: DateTime.now(),
        simSlot: null,
        historyId: 0,
      ));

      setState(() {
        _testResult = result.success
            ? 'OK - Test message sent successfully'
            : 'Error: ${result.errorMessage}';
      });
    } catch (e) {
      setState(() => _testResult = 'Error: $e');
    } finally {
      if (mounted) setState(() => _isTesting = false);
    }
  }

  Widget _sectionHeader(String title) {
    return Text(
      title,
      style: AppTypography.titleMd.copyWith(color: AppColors.onSurface),
    );
  }
}
