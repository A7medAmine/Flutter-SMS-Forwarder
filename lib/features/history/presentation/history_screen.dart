import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../history/domain/history_repository.dart';
import '../../../core/database/app_database.dart';
import '../../../core/theme/app_colors.dart';

final historyListProvider = FutureProvider.autoDispose<List<MessageHistoryData>>((ref) {
  final repo = ref.watch(historyRepositoryProvider);
  return repo.getFiltered(const HistoryFilter());
});

class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  final _searchController = TextEditingController();
  String _statusFilter = 'all';
  String _destFilter = 'all';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final historyAsync = ref.watch(historyListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (v) async {
              final repo = ref.read(historyRepositoryProvider);
              if (v == 'export_csv') {
                final csv = await repo.exportCsv(_buildFilter());
                await repo.shareExport(csv, 'history_export.csv');
              } else if (v == 'export_json') {
                final json = await repo.exportJson(_buildFilter());
                await repo.shareExport(json, 'history_export.json');
              } else if (v == 'clear_all') {
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Clear All History'),
                    content: const Text('This cannot be undone. All history entries will be permanently deleted.'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
                      TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Clear All', style: TextStyle(color: AppColors.error))),
                    ],
                  ),
                );
                if (confirmed == true) {
                  await repo.deleteAll();
                  ref.invalidate(historyListProvider);
                }
              } else if (v == 'clear_older') {
                final days = await showDialog<int>(
                  context: context,
                  builder: (ctx) => _ClearDaysDialog(),
                );
                if (days != null) {
                  await repo.deleteBefore(DateTime.now().subtract(Duration(days: days)));
                  ref.invalidate(historyListProvider);
                }
              }
            },
            itemBuilder: (_) => [
              const PopupMenuItem(value: 'export_csv', child: ListTile(leading: Icon(Icons.table_chart), title: Text('Export CSV'))),
              const PopupMenuItem(value: 'export_json', child: ListTile(leading: Icon(Icons.code), title: Text('Export JSON'))),
              const PopupMenuDivider(),
              const PopupMenuItem(value: 'clear_older', child: ListTile(leading: Icon(Icons.date_range), title: Text('Clear Older Than...'))),
              const PopupMenuItem(value: 'clear_all', child: ListTile(leading: Icon(Icons.delete_forever, color: AppColors.error), title: Text('Clear All', style: TextStyle(color: AppColors.error)))),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildFilters(),
          const Divider(height: 1),
          Expanded(child: _buildList(historyAsync)),
        ],
      ),
    );
  }

  HistoryFilter _buildFilter() {
    return HistoryFilter(
      searchQuery: _searchController.text.isNotEmpty ? _searchController.text : null,
      status: _statusFilter,
      destinationMethod: _destFilter,
    );
  }

  void _onFilterChanged() {
    ref.invalidate(historyListProvider);
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search by contact, number, or message...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(icon: const Icon(Icons.clear), onPressed: () { _searchController.clear(); _onFilterChanged(); })
              : null,
        ),
        onChanged: (_) => _onFilterChanged(),
      ),
    );
  }

  Widget _buildFilters() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: DropdownButtonFormField<String>(
              value: _statusFilter,
              isDense: true,
              decoration: const InputDecoration(labelText: 'Status', isDense: true, contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8)),
              items: const [
                DropdownMenuItem(value: 'all', child: Text('All')),
                DropdownMenuItem(value: 'received', child: Text('Received')),
                DropdownMenuItem(value: 'matched', child: Text('Matched')),
                DropdownMenuItem(value: 'forwarded', child: Text('Forwarded')),
                DropdownMenuItem(value: 'filtered', child: Text('Filtered')),
              ],
              onChanged: (v) { setState(() => _statusFilter = v!); _onFilterChanged(); },
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: DropdownButtonFormField<String>(
              value: _destFilter,
              isDense: true,
              decoration: const InputDecoration(labelText: 'Method', isDense: true, contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8)),
              items: const [
                DropdownMenuItem(value: 'all', child: Text('All')),
                DropdownMenuItem(value: 'sms', child: Text('SMS')),
                DropdownMenuItem(value: 'telegram', child: Text('Telegram')),
                DropdownMenuItem(value: 'email', child: Text('Email')),
              ],
              onChanged: (v) { setState(() => _destFilter = v!); _onFilterChanged(); },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(AsyncValue<List<MessageHistoryData>> async) {
    return async.when(
      data: (items) {
        if (items.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.history, size: 64, color: AppColors.outlineVariant),
                const SizedBox(height: 16),
                Text('No history entries', style: AppTypography.bodyLg),
                const SizedBox(height: 4),
                Text('Messages received will appear here', style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
              ],
            ),
          );
        }
        return RefreshIndicator(
          onRefresh: () async => ref.invalidate(historyListProvider),
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) => _HistoryCard(item: items[index]),
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  final MessageHistoryData item;
  const _HistoryCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final dests = (item.destinationsAttempted ?? '').split(',');
    final statuses = (item.destinationStatus ?? '').split(',');
    final time = DateTime.fromMillisecondsSinceEpoch(item.createdAt);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppColors.outlineVariant),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _showDetail(context),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 36, height: 36,
                    decoration: BoxDecoration(
                      color: _statusColor(item.historyStatus).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Icon(_statusIcon(item.historyStatus), color: _statusColor(item.historyStatus), size: 18),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.contactName ?? item.senderNumber, style: AppTypography.titleMd),
                        const SizedBox(height: 2),
                        Text(_formatTime(time), style: AppTypography.labelSm.copyWith(color: AppColors.onSurfaceVariant)),
                      ],
                    ),
                  ),
                  _statusBadge(item.historyStatus),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                item.messageBody,
                style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (dests.isNotEmpty && dests[0].isNotEmpty) ...[
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  children: List.generate(dests.length, (i) {
                    return _destBadge(dests[i], i < statuses.length ? statuses[i] : '');
                  }),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _showDetail(BuildContext context) {
    final dests = (item.destinationsAttempted ?? '').split(',');
    final statuses = (item.destinationStatus ?? '').split(',');
    final errors = (item.destinationErrors ?? '').split(' | ');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        maxChildSize: 0.9,
        minChildSize: 0.4,
        expand: false,
        builder: (ctx, scrollController) => ListView(
          controller: scrollController,
          padding: const EdgeInsets.all(20),
          children: [
            Center(
              child: Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.outlineVariant, borderRadius: BorderRadius.circular(2))),
            ),
            const SizedBox(height: 16),
            Text('Message Details', style: AppTypography.headlineSm),
            const SizedBox(height: 16),
            _detailRow('Contact', item.contactName ?? '-'),
            _detailRow('Number', item.senderNumber),
            _detailRow('SIM', item.simSlot ?? '-'),
            _detailRow('Time', _formatTime(DateTime.fromMillisecondsSinceEpoch(item.createdAt))),
            _detailRow('Status', item.historyStatus),
            if (item.matchedRuleId != null) _detailRow('Rule ID', '${item.matchedRuleId}'),
            const SizedBox(height: 12),
            Text('Message Body', style: AppTypography.titleMd),
            const SizedBox(height: 4),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: AppColors.surfaceContainerHighest, borderRadius: BorderRadius.circular(8)),
              child: Text(item.messageBody, style: AppTypography.bodyMd),
            ),
            if (dests.isNotEmpty && dests[0].isNotEmpty) ...[
              const SizedBox(height: 16),
              Text('Destinations', style: AppTypography.titleMd),
              const SizedBox(height: 8),
              ...List.generate(dests.length, (i) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Icon(_destIcon(dests[i]), size: 20, color: AppColors.primary),
                        const SizedBox(width: 8),
                        Expanded(child: Text(dests[i], style: AppTypography.bodyLg)),
                        _destBadge(dests[i], i < statuses.length ? statuses[i] : ''),
                      ],
                    ),
                  ),
                );
              }),
              if (errors.any((e) => e.isNotEmpty)) ...[
                const SizedBox(height: 12),
                Text('Errors', style: AppTypography.titleMd.copyWith(color: AppColors.error)),
                const SizedBox(height: 4),
                ...List.generate(errors.length, (i) {
                  if (errors[i].isEmpty) return const SizedBox.shrink();
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(errors[i], style: AppTypography.bodyMd.copyWith(color: AppColors.error)),
                  );
                }),
              ],
            ],
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 100, child: Text(label, style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant))),
          Expanded(child: Text(value, style: AppTypography.bodyLg)),
        ],
      ),
    );
  }

  Widget _destBadge(String method, String status) {
    Color color;
    switch (status) {
      case 'sent': color = AppColors.success; break;
      case 'failed': color = AppColors.error; break;
      case 'pending': color = AppColors.warning; break;
      default: color = AppColors.onSurfaceVariant;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(8)),
      child: Text('$method: $status', style: AppTypography.labelSm.copyWith(color: color, fontSize: 10)),
    );
  }

  Color _statusColor(String s) {
    switch (s) {
      case 'matched': return AppColors.primary;
      case 'forwarded': return AppColors.success;
      case 'filtered': return AppColors.onSurfaceVariant;
      default: return AppColors.warning;
    }
  }

  IconData _statusIcon(String s) {
    switch (s) {
      case 'matched': return Icons.check_circle_outline;
      case 'forwarded': return Icons.arrow_upward;
      case 'filtered': return Icons.filter_alt_off;
      default: return Icons.sms;
    }
  }

  Widget _statusBadge(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: _statusColor(status).withValues(alpha: 0.12), borderRadius: BorderRadius.circular(8)),
      child: Text(status, style: AppTypography.labelSm.copyWith(color: _statusColor(status))),
    );
  }

  IconData _destIcon(String m) {
    switch (m) {
      case 'sms': return Icons.sms;
      case 'telegram': return Icons.telegram;
      case 'email': return Icons.email;
      default: return Icons.arrow_forward;
    }
  }

  String _formatTime(DateTime dt) {
    return '${dt.year}-${_p(dt.month)}-${_p(dt.day)} ${_p(dt.hour)}:${_p(dt.minute)}';
  }

  String _p(int n) => n.toString().padLeft(2, '0');
}

class _ClearDaysDialog extends StatefulWidget {
  @override
  State<_ClearDaysDialog> createState() => _ClearDaysDialogState();
}

class _ClearDaysDialogState extends State<_ClearDaysDialog> {
  int _days = 30;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Clear Older Than'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Delete history entries older than:'),
          const SizedBox(height: 16),
          Row(
            children: [
              const Text('Days: '),
              DropdownButton<int>(
                value: _days,
                items: [7, 14, 30, 60, 90].map((d) => DropdownMenuItem(value: d, child: Text('$d days'))).toList(),
                onChanged: (v) => setState(() => _days = v!),
              ),
            ],
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        FilledButton(onPressed: () => Navigator.pop(context, _days), child: const Text('Delete')),
      ],
    );
  }
}
