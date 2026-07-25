import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/daos.dart';
import '../../../core/theme/app_colors.dart';

final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionHeader('Forwarding Channels'),
          const SizedBox(height: 8),
          _SettingCard(icon: Icons.telegram, title: 'Telegram', subtitle: 'Configure bot token and chat ID', onTap: () => context.push('/settings/telegram')),
          const SizedBox(height: 8),
          _SettingCard(icon: Icons.email, title: 'Email', subtitle: 'Configure SMTP server and credentials', onTap: () => context.push('/settings/email')),
          const SizedBox(height: 8),
          _SettingCard(icon: Icons.sms, title: 'SMS', subtitle: 'Configure destination numbers for SMS forwarding', onTap: () => context.push('/settings/sms')),
          const SizedBox(height: 24),
          _sectionHeader('Appearance'),
          const SizedBox(height: 8),
          _buildThemeSelector(),
          const SizedBox(height: 8),
          _buildLanguageSelector(),
          const SizedBox(height: 24),
          _sectionHeader('Behavior'),
          const SizedBox(height: 8),
          _buildNotificationToggle(),
          const SizedBox(height: 8),
          _buildBootToggle(),
          const SizedBox(height: 8),
          _buildAutoRetryToggle(),
          const SizedBox(height: 8),
          _buildRetryInterval(),
          const SizedBox(height: 24),
          _sectionHeader('Data'),
          const SizedBox(height: 8),
          _SettingCard(icon: Icons.file_download, title: 'Export Settings', subtitle: 'Export all settings (secrets excluded)', onTap: _exportSettings),
          const SizedBox(height: 8),
          _SettingCard(icon: Icons.file_upload, title: 'Import Settings', subtitle: 'Import previously exported settings', onTap: _importSettings),
          const SizedBox(height: 8),
          _SettingCard(icon: Icons.backup, title: 'Backup Database', subtitle: 'Save encrypted DB backup to a file', onTap: _backupDatabase),
          const SizedBox(height: 8),
          _SettingCard(icon: Icons.restore, title: 'Restore Database', subtitle: 'Restore from a previous backup', onTap: _restoreDatabase),
          const SizedBox(height: 24),
          _sectionHeader('Content'),
          const SizedBox(height: 8),
          _SettingCard(icon: Icons.text_snippet, title: 'Message Templates', subtitle: 'Manage template placeholders', onTap: () => context.push('/settings/templates')),
          const SizedBox(height: 8),
          _SettingCard(icon: Icons.article, title: 'Logs', subtitle: 'View system logs', onTap: () => context.push('/logs')),
          const SizedBox(height: 24),
          _sectionHeader('App'),
          const SizedBox(height: 8),
          _SettingCard(icon: Icons.info_outline, title: 'About', subtitle: 'Version, licenses, and support', onTap: () => context.push('/about')),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 4),
      child: Text(title, style: AppTypography.labelLg.copyWith(color: AppColors.onSurfaceVariant)),
    );
  }

  Widget _buildThemeSelector() {
    final mode = ref.watch(themeModeProvider);
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: AppColors.outlineVariant)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(width: 44, height: 44, decoration: BoxDecoration(color: AppColors.primaryFixed, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.palette, color: AppColors.primary, size: 22)),
            const SizedBox(width: 16),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Theme', style: AppTypography.titleMd.copyWith(color: AppColors.onSurface)),
              Text('Choose light, dark, or system default', style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
            ])),
            SegmentedButton<ThemeMode>(
              segments: const [
                ButtonSegment(value: ThemeMode.light, icon: Icon(Icons.light_mode, size: 18)),
                ButtonSegment(value: ThemeMode.system, icon: Icon(Icons.auto_mode, size: 18)),
                ButtonSegment(value: ThemeMode.dark, icon: Icon(Icons.dark_mode, size: 18)),
              ],
              selected: {mode},
              onSelectionChanged: (s) => ref.read(themeModeProvider.notifier).state = s.first,
              style: ButtonStyle(visualDensity: VisualDensity.compact),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageSelector() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: AppColors.outlineVariant)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(width: 44, height: 44, decoration: BoxDecoration(color: AppColors.primaryFixed, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.language, color: AppColors.primary, size: 22)),
            const SizedBox(width: 16),
            Expanded(child: Text('Language', style: AppTypography.titleMd.copyWith(color: AppColors.onSurface))),
            DropdownButton<String>(
              value: 'en',
              underline: const SizedBox(),
              items: const [
                DropdownMenuItem(value: 'en', child: Text('English')),
                DropdownMenuItem(value: 'ar', child: Text('العربية')),
                DropdownMenuItem(value: 'fr', child: Text('Français')),
              ],
              onChanged: (_) {},
            ),
            const SizedBox(width: 8),
            Text('English only in this build\n(placeholder for l10n)', style: AppTypography.labelSm.copyWith(color: AppColors.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationToggle() {
    return _ToggleCard(
      icon: Icons.notifications,
      title: 'Persistent Notification',
      subtitle: 'Show foreground service notification (off may reduce reliability)',
      settingsKey: 'notification_enabled',
      defaultValue: 'true',
      ref: ref,
    );
  }

  Widget _buildBootToggle() {
    return _ToggleCard(
      icon: Icons.start,
      title: 'Run on Boot',
      subtitle: 'Auto-start forwarding service after device reboot',
      settingsKey: 'boot_enabled',
      defaultValue: 'true',
      ref: ref,
    );
  }

  Widget _buildAutoRetryToggle() {
    return _ToggleCard(
      icon: Icons.replay,
      title: 'Auto Retry',
      subtitle: 'Automatically retry failed forwards when connectivity restores',
      settingsKey: 'auto_retry_enabled',
      defaultValue: 'true',
      ref: ref,
    );
  }

  Widget _buildRetryInterval() {
    return _buildNumberSetting('retry_interval_minutes', 'Retry Interval', 'Minutes between retry attempts', 15, ref);
  }

  Widget _buildNumberSetting(String key, String title, String subtitle, int defaultVal, WidgetRef ref) {
    return _ValueCard(
      icon: Icons.timer,
      title: title,
      subtitle: subtitle,
      initialValue: defaultVal,
      settingsKey: key,
      ref: ref,
    );
  }

  Future<void> _exportSettings() async {
    try {
      final db = ref.read(appDatabaseProvider);
      final dao = SettingsDao(db);
      final allSettings = await dao.getAll();
      final export = <String, String>{};
      for (final s in allSettings) {
        // Skip secrets — export marker instead
        if (s.settingKey.contains('password') || s.settingKey.contains('token')) {
          export[s.settingKey] = '[REDACTED - re-enter manually]';
        } else {
          export[s.settingKey] = s.value;
        }
      }
      final json = const JsonEncoder.withIndent('  ').convert(export);
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/sms_forward_settings.json');
      await file.writeAsString(json);
      await SharePlus.instance.share(ShareParams(files: [XFile(file.path)], text: 'Settings Export'));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Export failed: $e')));
    }
  }

  Future<void> _importSettings() async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Import via file picker coming in a future update. For now, manually copy the JSON content into the app.')),
    );
  }

  Future<void> _backupDatabase() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final dbFile = File('${dir.path}/sms_forward_pro.db');
      if (!await dbFile.exists()) {
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Database file not found')));
        return;
      }
      final backupFile = File('${dir.path}/sms_forward_pro_backup.db');
      await dbFile.copy(backupFile.path);
      await SharePlus.instance.share(ShareParams(files: [XFile(backupFile.path)], text: 'Database Backup'));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Backup failed: $e')));
    }
  }

  Future<void> _restoreDatabase() async {
    if (mounted) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Restore Database'),
          content: const Text('This will REPLACE your current database with the backup. All current data will be lost. This cannot be undone.'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
            TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Restore', style: TextStyle(color: AppColors.error))),
          ],
        ),
      );
      if (confirmed == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Restore via file picker coming in a future update. Place the backup as sms_forward_pro_backup.db in the app documents directory.')),
        );
      }
    }
  }
}

class _ToggleCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String settingsKey;
  final String defaultValue;
  final WidgetRef ref;

  const _ToggleCard({required this.icon, required this.title, required this.subtitle, required this.settingsKey, required this.defaultValue, required this.ref});

  @override
  State<_ToggleCard> createState() => _ToggleCardState();
}

class _ToggleCardState extends State<_ToggleCard> {
  bool _value = true;
  bool _loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_loaded) _load();
  }

  Future<void> _load() async {
    final db = widget.ref.read(appDatabaseProvider);
    final dao = SettingsDao(db);
    final val = await dao.get(widget.settingsKey);
    if (mounted) {
      setState(() {
        _value = (val ?? widget.defaultValue) == 'true';
        _loaded = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: AppColors.outlineVariant)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(width: 44, height: 44, decoration: BoxDecoration(color: AppColors.primaryFixed, borderRadius: BorderRadius.circular(12)), child: Icon(widget.icon, color: AppColors.primary, size: 22)),
            const SizedBox(width: 16),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(widget.title, style: AppTypography.titleMd.copyWith(color: AppColors.onSurface)),
              Text(widget.subtitle, style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
            ])),
            Switch(
              value: _value,
              onChanged: (v) async {
                setState(() => _value = v);
                final db = widget.ref.read(appDatabaseProvider);
                final dao = SettingsDao(db);
                await dao.set(widget.settingsKey, v ? 'true' : 'false');
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ValueCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final int initialValue;
  final String settingsKey;
  final WidgetRef ref;

  const _ValueCard({required this.icon, required this.title, required this.subtitle, required this.initialValue, required this.settingsKey, required this.ref});

  @override
  State<_ValueCard> createState() => _ValueCardState();
}

class _ValueCardState extends State<_ValueCard> {
  int _value = 15;
  bool _loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_loaded) _load();
  }

  Future<void> _load() async {
    final db = widget.ref.read(appDatabaseProvider);
    final dao = SettingsDao(db);
    final val = await dao.get(widget.settingsKey);
    if (mounted) {
      setState(() {
        _value = int.tryParse(val ?? '') ?? widget.initialValue;
        _loaded = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: AppColors.outlineVariant)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(width: 44, height: 44, decoration: BoxDecoration(color: AppColors.primaryFixed, borderRadius: BorderRadius.circular(12)), child: Icon(widget.icon, color: AppColors.primary, size: 22)),
            const SizedBox(width: 16),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(widget.title, style: AppTypography.titleMd.copyWith(color: AppColors.onSurface)),
              Text(widget.subtitle, style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
            ])),
            const SizedBox(width: 12),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: _value > 1 ? () async {
                    setState(() => _value--);
                    final db = widget.ref.read(appDatabaseProvider);
                    final dao = SettingsDao(db);
                    await dao.set(widget.settingsKey, '$_value');
                  } : null,
                ),
                Text('$_value min', style: AppTypography.bodyLg),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: _value < 120 ? () async {
                    setState(() => _value++);
                    final db = widget.ref.read(appDatabaseProvider);
                    final dao = SettingsDao(db);
                    await dao.set(widget.settingsKey, '$_value');
                  } : null,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SettingCard({required this.icon, required this.title, required this.subtitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: AppColors.outlineVariant)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(width: 44, height: 44, decoration: BoxDecoration(color: AppColors.primaryFixed, borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: AppColors.primary, size: 22)),
              const SizedBox(width: 16),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: AppTypography.titleMd.copyWith(color: AppColors.onSurface)),
                const SizedBox(height: 2),
                Text(subtitle, style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
              ])),
              const Icon(Icons.chevron_right, color: AppColors.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}
