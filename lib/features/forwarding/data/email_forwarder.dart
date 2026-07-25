import 'dart:developer' as developer;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';
import '../domain/forwarder.dart';
import '../domain/forward_payload.dart';
import '../../../core/database/daos.dart';
import '../../../core/database/app_database.dart';
import '../../rules/domain/template_renderer.dart';

Future<void> sendMessage(Message msg, SmtpServer server) async {
  final smtp = SMTP(server);
  await smtp.send(msg);
  smtp.close();
}

class EmailForwarder extends Forwarder {
  final Ref _ref;

  EmailForwarder(this._ref) : super('email');

  @override
  Future<ForwardResult> send(ForwardPayload payload) async {
    try {
      final config = await _loadConfig();
      if (config == null) {
        return const ForwardResult(
          method: 'email', success: false, errorMessage: 'Email not configured');
      }

      final smtpServer = config.useSsl
          ? SmtpServer(config.host, port: config.port, username: config.username, password: config.password, ssl: true)
          : SmtpServer(config.host, port: config.port, username: config.username, password: config.password, ssl: false);

      final subject = _renderSubject(config.subject, payload);
      final msg = Message()
        ..from = Address(config.username, config.displayName ?? 'SMS Forward')
        ..recipients.add(config.toEmail)
        ..subject = subject
        ..text = payload.body;

      await sendMessage(msg, smtpServer);

      return ForwardResult(
        method: 'email',
        success: true,
        destinationNumber: config.toEmail,
      );
    } catch (e) {
      developer.log('Email send error: $e', name: 'EmailForwarder');
      return ForwardResult(method: 'email', success: false, errorMessage: e.toString());
    }
  }

  String _renderSubject(String? template, ForwardPayload payload) {
    if (template == null || template.isEmpty) return 'Forwarded SMS from ${payload.contactName}';
    final renderer = TemplateRenderer();
    return renderer.renderFromString(
      template: template,
      contactName: payload.contactName,
      number: payload.senderNumber,
      message: payload.body,
      sim: payload.simSlot ?? 'Default',
      ruleId: payload.historyId,
      ruleName: '',
      dateTime: payload.receivedAt,
    );
  }

  Future<_EmailConfig?> _loadConfig() async {
    final db = _ref.read(appDatabaseProvider);
    final dao = SettingsDao(db);

    final host = await dao.get('email_smtp_host');
    final username = await dao.get('email_username');
    final password = await dao.get('email_password');
    final toEmail = await dao.get('email_to_address');
    if (username == null || password == null || toEmail == null) return null;

    final portStr = await dao.get('email_smtp_port');
    final useSslStr = await dao.get('email_use_ssl');
    final subject = await dao.get('email_subject');
    final displayName = await dao.get('email_display_name');

    return _EmailConfig(
      host: host ?? 'smtp.gmail.com',
      port: int.tryParse(portStr ?? '') ?? 587,
      useSsl: useSslStr == 'true',
      username: username,
      password: password,
      toEmail: toEmail,
      subject: subject ?? 'Forwarded SMS: {contact}',
      displayName: displayName,
    );
  }
}

class _EmailConfig {
  final String host;
  final int port;
  final bool useSsl;
  final String username;
  final String password;
  final String toEmail;
  final String? subject;
  final String? displayName;

  const _EmailConfig({
    required this.host,
    required this.port,
    required this.useSsl,
    required this.username,
    required this.password,
    required this.toEmail,
    this.subject,
    this.displayName,
  });
}
