import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionHeader('Forwarding Channels'),
          const SizedBox(height: 8),
          _SettingCard(
            icon: Icons.telegram,
            title: 'Telegram',
            subtitle: 'Configure bot token and chat ID',
            onTap: () => context.push('/settings/telegram'),
          ),
          const SizedBox(height: 8),
          _SettingCard(
            icon: Icons.email,
            title: 'Email',
            subtitle: 'Configure SMTP server and credentials',
            onTap: () => context.push('/settings/email'),
          ),
          const SizedBox(height: 8),
          _SettingCard(
            icon: Icons.sms,
            title: 'SMS',
            subtitle: 'Configure destination numbers for SMS forwarding',
            onTap: () => context.push('/settings/sms'),
          ),
          const SizedBox(height: 24),
          _sectionHeader('Content'),
          const SizedBox(height: 8),
          _SettingCard(
            icon: Icons.text_snippet,
            title: 'Message Templates',
            subtitle: 'Manage template placeholders for forwarded messages',
            onTap: () => context.push('/settings/templates'),
          ),
          const SizedBox(height: 24),
          _sectionHeader('App'),
          const SizedBox(height: 8),
          _SettingCard(
            icon: Icons.info_outline,
            title: 'About',
            subtitle: 'Version, licenses, and support',
            onTap: () => context.push('/about'),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 4),
      child: Text(
        title,
        style: AppTypography.labelLg.copyWith(color: AppColors.onSurfaceVariant),
      ),
    );
  }
}

class _SettingCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SettingCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppColors.outlineVariant),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.primaryFixed,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppColors.primary, size: 22),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTypography.titleMd.copyWith(color: AppColors.onSurface)),
                    const SizedBox(height: 2),
                    Text(subtitle, style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}
