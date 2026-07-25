import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/daos.dart';
import '../../../core/database/app_database.dart';
import '../../../core/di/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../forwarding/domain/forward_payload.dart';

class EmailSettingsScreen extends ConsumerStatefulWidget {
  const EmailSettingsScreen({super.key});

  @override
  ConsumerState<EmailSettingsScreen> createState() => _EmailSettingsScreenState();
}

class _EmailSettingsScreenState extends ConsumerState<EmailSettingsScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _toEmailController = TextEditingController();
  final _hostController = TextEditingController(text: 'smtp.gmail.com');
  final _portController = TextEditingController(text: '587');
  final _subjectController = TextEditingController(text: 'Forwarded SMS: {contact}');
  bool _useSsl = false;
  bool _isSaving = false;
  bool _isTesting = false;
  String? _testResult;
  bool _loaded = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _toEmailController.dispose();
    _hostController.dispose();
    _portController.dispose();
    _subjectController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) _loadSettings();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Email Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionHeader('SMTP Configuration'),
          const SizedBox(height: 8),
          TextField(
            controller: _hostController,
            decoration: const InputDecoration(
              labelText: 'SMTP Host',
              hintText: 'smtp.gmail.com',
              prefixIcon: Icon(Icons.dns),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: TextField(
                  controller: _portController,
                  decoration: const InputDecoration(
                    labelText: 'Port',
                    hintText: '587',
                    prefixIcon: Icon(Icons.numbers),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                flex: 3,
                child: DropdownButtonFormField<String>(
                  value: _useSsl ? 'SSL' : 'STARTTLS',
                  decoration: const InputDecoration(
                    labelText: 'Encryption',
                    prefixIcon: Icon(Icons.lock),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'STARTTLS', child: Text('STARTTLS (port 587)')),
                    DropdownMenuItem(value: 'SSL', child: Text('SSL (port 465)')),
                  ],
                  onChanged: (v) {
                    if (v != null) {
                      setState(() {
                        _useSsl = v == 'SSL';
                        _portController.text = _useSsl ? '465' : '587';
                      });
                    }
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _sectionHeader('Credentials'),
          const SizedBox(height: 8),
          TextField(
            controller: _usernameController,
            decoration: const InputDecoration(
              labelText: 'Email Address',
              hintText: 'your.email@gmail.com',
              prefixIcon: Icon(Icons.email),
            ),
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _passwordController,
            decoration: const InputDecoration(
              labelText: 'App Password',
              hintText: '16-character app password',
              helperText: 'Gmail: use App Password, not your regular password',
              prefixIcon: Icon(Icons.key),
            ),
            obscureText: true,
          ),
          const SizedBox(height: 16),
          _sectionHeader('Recipient'),
          const SizedBox(height: 8),
          TextField(
            controller: _toEmailController,
            decoration: const InputDecoration(
              labelText: 'Forward To',
              hintText: 'forward@example.com',
              prefixIcon: Icon(Icons.send),
            ),
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),
          _sectionHeader('Message Template'),
          const SizedBox(height: 8),
          TextField(
            controller: _subjectController,
            decoration: const InputDecoration(
              labelText: 'Subject Line',
              helperText: 'Use {contact} {number} {message} {date} {time} {sim} {device} {rule}',
              prefixIcon: Icon(Icons.subject),
            ),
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
              label: Text(_isTesting ? 'Sending…' : 'Send Test Email'),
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
    final username = await dao.get('email_username');
    final password = await dao.get('email_password');
    final toEmail = await dao.get('email_to_address');
    final host = await dao.get('email_smtp_host');
    final port = await dao.get('email_smtp_port');
    final useSsl = await dao.get('email_use_ssl');
    final subject = await dao.get('email_subject');
    setState(() {
      _usernameController.text = username ?? '';
      _passwordController.text = password ?? '';
      _toEmailController.text = toEmail ?? '';
      _hostController.text = host ?? 'smtp.gmail.com';
      _portController.text = port ?? '587';
      _useSsl = useSsl == 'true';
      _subjectController.text = subject ?? 'Forwarded SMS: {contact}';
      _loaded = true;
    });
  }

  Future<void> _saveSettings() async {
    setState(() => _isSaving = true);
    try {
      final db = ref.read(appDatabaseProvider);
      final dao = SettingsDao(db);
      await dao.set('email_username', _usernameController.text.trim());
      await dao.set('email_password', _passwordController.text.trim());
      await dao.set('email_to_address', _toEmailController.text.trim());
      await dao.set('email_smtp_host', _hostController.text.trim());
      await dao.set('email_smtp_port', _portController.text.trim());
      await dao.set('email_use_ssl', _useSsl ? 'true' : 'false');
      await dao.set('email_subject', _subjectController.text.trim());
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
      await dao.set('email_username', _usernameController.text.trim());
      await dao.set('email_password', _passwordController.text.trim());
      await dao.set('email_to_address', _toEmailController.text.trim());
      await dao.set('email_smtp_host', _hostController.text.trim());
      await dao.set('email_smtp_port', _portController.text.trim());
      await dao.set('email_use_ssl', _useSsl ? 'true' : 'false');
      await dao.set('email_subject', _subjectController.text.trim());

      final forwarder = ref.read(emailForwarderProvider);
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
            ? 'OK - Test email sent successfully'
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
