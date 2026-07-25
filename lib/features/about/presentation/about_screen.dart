import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../../core/theme/app_colors.dart';

final versionProvider = FutureProvider<String>((ref) async {
  final info = await PackageInfo.fromPlatform();
  return '${info.version} (build ${info.buildNumber})';
});

class AboutScreen extends ConsumerWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final versionAsync = ref.watch(versionProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 24),
          Center(
            child: Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: AppColors.primaryContainer,
                borderRadius: BorderRadius.circular(44),
              ),
              child: const Icon(
                Icons.sms,
                size: 44,
                color: AppColors.onPrimary,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              'SMS Forward Pro',
              style: AppTypography.headlineSm.copyWith(color: AppColors.onSurface),
            ),
          ),
          const SizedBox(height: 4),
          Center(
            child: versionAsync.when(
              data: (v) => Text('Version $v', style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
              loading: () => const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)),
              error: (_, __) => Text('Version 1.0.0', style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
            ),
          ),
          const SizedBox(height: 24),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Description', style: AppTypography.titleMd),
                  const SizedBox(height: 8),
                  Text(
                    'Personal SMS forwarding automation tool. '
                    'Automatically forwards incoming SMS messages to Telegram, Email, or another SIM card '
                    'based on customizable rules with OTP detection, keyword matching, regex patterns, '
                    'schedule filtering, SIM-based routing, and offline queue with auto-retry.',
                    style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Technical Details', style: AppTypography.titleMd),
                  const SizedBox(height: 8),
                  _infoRow('Architecture', 'Clean Architecture + MVVM'),
                  _infoRow('State Management', 'Riverpod'),
                  _infoRow('Database', 'Drift (SQLite) + SQLCipher'),
                  _infoRow('Encryption', 'AES-256 via SQLCipher'),
                  _infoRow('Min SDK', 'Android 8 (API 26)'),
                  _infoRow('Target SDK', 'Android 15 (API 35)'),
                  _infoRow('Forwarding', 'SMS (SmsManager), Telegram (Bot API), Email (SMTP/mailer)'),
                  _infoRow('Queue', 'Offline store-and-forward with configurable retry'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Build History', style: AppTypography.titleMd),
                  const SizedBox(height: 8),
                  _buildPhase('Phase 1', 'Scaffold, DB, permissions, service, theme'),
                  _buildPhase('Phase 2', 'Rule engine, template renderer, rules/templates screens'),
                  _buildPhase('Phase 3', 'Real forwarders (SMS/Telegram/Email), settings screens, encrypted storage'),
                  _buildPhase('Phase 4', 'Offline queue + retry, full History/Logs screens, dashboard stats, notifications, backup/restore, polish'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 140, child: Text(label, style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant))),
          Expanded(child: Text(value, style: AppTypography.bodyMd.copyWith(color: AppColors.onSurface))),
        ],
      ),
    );
  }

  Widget _buildPhase(String name, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 20, height: 20, margin: const EdgeInsets.only(top: 1),
            decoration: BoxDecoration(color: AppColors.success.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.check, size: 14, color: AppColors.success),
          ),
          const SizedBox(width: 10),
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: AppTypography.labelLg.copyWith(color: AppColors.onSurface)),
              Text(description, style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
            ],
          )),
        ],
      ),
    );
  }
}
