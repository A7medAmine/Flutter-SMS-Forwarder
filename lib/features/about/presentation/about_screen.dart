import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';

class AboutScreen extends ConsumerWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
            child: Text(
              'Version 1.0.0',
              style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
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
                  Text('About', style: AppTypography.titleMd),
                  const SizedBox(height: 8),
                  Text(
                    'SMS Forward Pro automatically forwards incoming SMS messages to Telegram, Email, or another SIM card based on customizable rules.',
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
                  _infoRow('Min SDK', 'Android 8 (API 26)'),
                  _infoRow('Target SDK', 'Android 15 (API 35)'),
                  _infoRow('Encryption', 'AES-256 via SQLCipher'),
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
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTypography.bodyMd.copyWith(color: AppColors.onSurface),
            ),
          ),
        ],
      ),
    );
  }
}
