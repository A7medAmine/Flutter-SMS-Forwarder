import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/daos.dart';
import '../../../core/theme/app_colors.dart';

final logsListProvider = FutureProvider.autoDispose<List<EventLog>>((ref) {
  final db = ref.read(appDatabaseProvider);
  final dao = LogsDao(db);
  return dao.getAll(limit: 500);
});

class LogsScreen extends ConsumerStatefulWidget {
  const LogsScreen({super.key});

  @override
  ConsumerState<LogsScreen> createState() => _LogsScreenState();
}

class _LogsScreenState extends ConsumerState<LogsScreen> {
  String _levelFilter = 'all';
  String _categoryFilter = 'all';

  @override
  Widget build(BuildContext context) {
    final logsAsync = ref.watch(logsListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Logs'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (v) async {
              final db = ref.read(appDatabaseProvider);
              final dao = LogsDao(db);
              final logs = await dao.getAll(limit: 5000);
              final filtered = _applyFilters(logs);

              if (v == 'csv') {
                final buffer = StringBuffer();
                buffer.writeln('Level,Category,Message,CreatedAt');
                for (final l in filtered) {
                  buffer.writeln('${l.logLevel},${l.logCategory},"${l.logMessage.replaceAll('"', '""')}",${DateTime.fromMillisecondsSinceEpoch(l.createdAt).toIso8601String()}');
                }
                final dir = await getTemporaryDirectory();
                final file = File('${dir.path}/logs_export.csv');
                await file.writeAsString(buffer.toString());
                await SharePlus.instance.share(ShareParams(files: [XFile(file.path)], text: 'Logs Export'));
              } else if (v == 'json') {
                final list = filtered.map((l) => {
                  'level': l.logLevel,
                  'category': l.logCategory,
                  'message': l.logMessage,
                  'created_at': DateTime.fromMillisecondsSinceEpoch(l.createdAt).toIso8601String(),
                }).toList();
                final json = const JsonEncoder.withIndent('  ').convert(list);
                final dir = await getTemporaryDirectory();
                final file = File('${dir.path}/logs_export.json');
                await file.writeAsString(json);
                await SharePlus.instance.share(ShareParams(files: [XFile(file.path)], text: 'Logs Export'));
              }
            },
            itemBuilder: (_) => [
              const PopupMenuItem(value: 'csv', child: ListTile(leading: Icon(Icons.table_chart), title: Text('Export CSV'))),
              const PopupMenuItem(value: 'json', child: ListTile(leading: Icon(Icons.code), title: Text('Export JSON'))),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          _buildFilters(),
          const Divider(height: 1),
          Expanded(child: logsAsync.when(
            data: (logs) {
              final filtered = _applyFilters(logs);
              if (filtered.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.article_outlined, size: 64, color: AppColors.outlineVariant),
                      const SizedBox(height: 16),
                      Text('No log entries', style: AppTypography.bodyLg),
                    ],
                  ),
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: filtered.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (_, i) {
                  final log = filtered[i];
                  final time = DateTime.fromMillisecondsSinceEpoch(log.createdAt);
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 8, height: 8, margin: const EdgeInsets.only(top: 6),
                          decoration: BoxDecoration(
                            color: _levelColor(log.logLevel),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  _badge(log.logLevel, _levelColor(log.logLevel)),
                                  const SizedBox(width: 6),
                                  _badge(log.logCategory, AppColors.primary),
                                  const Spacer(),
                                  Text('${_p(time.hour)}:${_p(time.minute)}:${_p(time.second)}', style: AppTypography.labelSm.copyWith(color: AppColors.onSurfaceVariant)),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(log.logMessage, style: AppTypography.bodyMd),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('$e')),
          )),
        ],
      ),
    );
  }

  List<EventLog> _applyFilters(List<EventLog> logs) {
    var result = logs;
    if (_levelFilter != 'all') result = result.where((l) => l.logLevel == _levelFilter).toList();
    if (_categoryFilter != 'all') result = result.where((l) => l.logCategory == _categoryFilter).toList();
    return result;
  }

  Widget _buildFilters() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: DropdownButtonFormField<String>(
              value: _levelFilter,
              isDense: true,
              decoration: const InputDecoration(labelText: 'Level', isDense: true, contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8)),
              items: const [
                DropdownMenuItem(value: 'all', child: Text('All Levels')),
                DropdownMenuItem(value: 'info', child: Text('Info')),
                DropdownMenuItem(value: 'warning', child: Text('Warning')),
                DropdownMenuItem(value: 'error', child: Text('Error')),
              ],
              onChanged: (v) => setState(() => _levelFilter = v!),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: DropdownButtonFormField<String>(
              value: _categoryFilter,
              isDense: true,
              decoration: const InputDecoration(labelText: 'Category', isDense: true, contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8)),
              items: const [
                DropdownMenuItem(value: 'all', child: Text('All')),
                DropdownMenuItem(value: 'filter', child: Text('Filter')),
                DropdownMenuItem(value: 'forward', child: Text('Forward')),
                DropdownMenuItem(value: 'retry', child: Text('Retry')),
                DropdownMenuItem(value: 'sms', child: Text('SMS')),
                DropdownMenuItem(value: 'smtp', child: Text('SMTP')),
                DropdownMenuItem(value: 'telegram', child: Text('Telegram')),
              ],
              onChanged: (v) => setState(() => _categoryFilter = v!),
            ),
          ),
        ],
      ),
    );
  }

  Color _levelColor(String level) {
    switch (level) {
      case 'error': return AppColors.error;
      case 'warning': return AppColors.warning;
      default: return AppColors.success;
    }
  }

  Widget _badge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(4)),
      child: Text(text, style: AppTypography.labelSm.copyWith(color: color, fontSize: 10)),
    );
  }

  String _p(int n) => n.toString().padLeft(2, '0');
}
