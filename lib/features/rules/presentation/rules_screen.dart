import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/daos.dart';
import '../../../core/theme/app_colors.dart';

final rulesListProvider = FutureProvider<List<Rule>>((ref) async {
  final db = ref.read(appDatabaseProvider);
  final dao = RulesDao(db);
  final rules = await dao.getAll();
  rules.sort((a, b) => b.priority.compareTo(a.priority));
  return rules;
});

class RulesScreen extends ConsumerWidget {
  const RulesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rulesAsync = ref.watch(rulesListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rules'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () => ref.invalidate(rulesListProvider),
          ),
        ],
      ),
      body: rulesAsync.when(
        data: (rules) {
          if (rules.isEmpty) {
            return _EmptyState(onCreate: () => context.push('/rules/new'));
          }
          return RefreshIndicator(
            onRefresh: () async => ref.invalidate(rulesListProvider),
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 8, bottom: 88),
              itemCount: rules.length,
              itemBuilder: (context, index) => _RuleCard(
                rule: rules[index],
                onToggle: (enabled) async {
                  final db = ref.read(appDatabaseProvider);
                  final dao = RulesDao(db);
                  await dao.updateEnabled(rules[index].id, enabled);
                  ref.invalidate(rulesListProvider);
                },
                onEdit: () => context.push('/rules/edit/${rules[index].id}'),
                onCopy: () async {
                  final db = ref.read(appDatabaseProvider);
                  final dao = RulesDao(db);
                  final original = rules[index];
                  final now = DateTime.now().millisecondsSinceEpoch;
                  await dao.insert(RulesCompanion(
                    ruleName: Value('${original.ruleName} (Copy)'),
                    mode: Value(original.mode),
                    isEnabled: const Value(0),
                    priority: const Value(100),
                    destinationMethods: Value(original.destinationMethods),
                    allowedSim: original.allowedSim != null ? Value(original.allowedSim!) : const Value.absent(),
                    keywords: original.keywords != null ? Value(original.keywords!) : const Value.absent(),
                    regexPattern: original.regexPattern != null ? Value(original.regexPattern!) : const Value.absent(),
                    timeStart: original.timeStart != null ? Value(original.timeStart!) : const Value.absent(),
                    timeEnd: original.timeEnd != null ? Value(original.timeEnd!) : const Value.absent(),
                    weekdays: original.weekdays != null ? Value(original.weekdays!) : const Value.absent(),
                    contactList: original.contactList != null ? Value(original.contactList!) : const Value.absent(),
                    otpDigitLengths: original.otpDigitLengths != null ? Value(original.otpDigitLengths!) : const Value.absent(),
                    selectedTemplateId: original.selectedTemplateId != null ? Value(original.selectedTemplateId!) : const Value.absent(),
                    createdAt: Value(now),
                    updatedAt: Value(now),
                  ));
                  ref.invalidate(rulesListProvider);
                },
                onDelete: () async {
                  final confirmed = await showDialog<bool>(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Delete Rule'),
                      content: Text('Delete "${rules[index].ruleName}"?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx, false),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(ctx, true),
                          child: Text('Delete', style: TextStyle(color: AppColors.error)),
                        ),
                      ],
                    ),
                  );
                  if (confirmed == true) {
                    final db = ref.read(appDatabaseProvider);
                    final dao = RulesDao(db);
                    await dao.deleteById(rules[index].id);
                    ref.invalidate(rulesListProvider);
                  }
                },
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48, color: AppColors.error),
              const SizedBox(height: 16),
              Text('Failed to load rules', style: TextStyle(color: AppColors.error)),
            ],
          ),
        ),
      ),
      floatingActionButton: Visibility(
        visible: rulesAsync.valueOrNull?.isNotEmpty ?? true,
        child: FloatingActionButton.extended(
          onPressed: () => context.push('/rules/new'),
          icon: const Icon(Icons.add),
          label: const Text('Create Rule'),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onCreate;
  const _EmptyState({required this.onCreate});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(60),
              ),
              child: const Icon(
                Icons.rule_outlined,
                size: 56,
                color: AppColors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'No Rules Yet',
              style: AppTypography.titleMd.copyWith(color: AppColors.onSurface),
            ),
            const SizedBox(height: 8),
            Text(
              'Create forwarding rules to filter and route SMS messages.',
              textAlign: TextAlign.center,
              style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onCreate,
              icon: const Icon(Icons.add),
              label: const Text('Create First Rule'),
            ),
          ],
        ),
      ),
    );
  }
}

class _RuleCard extends StatelessWidget {
  final Rule rule;
  final ValueChanged<bool> onToggle;
  final VoidCallback onEdit;
  final VoidCallback onCopy;
  final VoidCallback onDelete;

  const _RuleCard({
    required this.rule,
    required this.onToggle,
    required this.onEdit,
    required this.onCopy,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final isEnabled = rule.isEnabled == 1;
    final modeLabel = _modeLabel(rule.mode);
    final destLabel = _destLabel(rule.destinationMethods);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isEnabled ? AppColors.primaryFixed : AppColors.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _modeIcon(rule.mode),
                    size: 22,
                    color: isEnabled ? AppColors.onPrimaryFixed : AppColors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        rule.ruleName,
                        style: AppTypography.titleMd.copyWith(
                          color: isEnabled ? AppColors.onSurface : AppColors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        modeLabel,
                        style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: isEnabled,
                  onChanged: onToggle,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _InfoChip(label: destLabel, icon: Icons.arrow_forward_rounded),
                const SizedBox(width: 8),
                _InfoChip(
                  label: 'Priority ${rule.priority}',
                  icon: Icons.low_priority,
                ),
              ],
            ),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit_outlined, size: 20),
                  onPressed: onEdit,
                  tooltip: 'Edit',
                ),
                IconButton(
                  icon: const Icon(Icons.copy_outlined, size: 20),
                  onPressed: onCopy,
                  tooltip: 'Duplicate',
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, size: 20),
                  onPressed: onDelete,
                  tooltip: 'Delete',
                  color: AppColors.error,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  IconData _modeIcon(String mode) {
    switch (mode) {
      case 'forwardAll': return Icons.all_inclusive;
      case 'onlyContacts': return Icons.contacts;
      case 'ignoreContacts': return Icons.contacts_outlined;
      case 'otpOnly': return Icons.password;
      case 'keywords': return Icons.text_fields;
      case 'regex': return Icons.code;
      default: return Icons.rule;
    }
  }

  String _modeLabel(String mode) {
    switch (mode) {
      case 'forwardAll': return 'Forward All';
      case 'onlyContacts': return 'Contacts Only';
      case 'ignoreContacts': return 'Ignore Contacts';
      case 'otpOnly': return 'OTP Detection';
      case 'keywords': return 'Keywords';
      case 'regex': return 'Regex Pattern';
      default: return mode;
    }
  }

  String _destLabel(int mask) {
    final parts = <String>[];
    if (mask & 1 != 0) parts.add('SMS');
    if (mask & 2 != 0) parts.add('Telegram');
    if (mask & 4 != 0) parts.add('Email');
    return parts.isEmpty ? 'No destinations' : parts.join(', ');
  }
}

class _InfoChip extends StatelessWidget {
  final String label;
  final IconData icon;
  const _InfoChip({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.onSurfaceVariant),
          const SizedBox(width: 4),
          Text(label, style: AppTypography.labelSm.copyWith(color: AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }
}
