import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/daos.dart';
import '../../../core/theme/app_colors.dart';

final templatesListProvider = FutureProvider<List<MessageTemplate>>((ref) async {
  final db = ref.read(appDatabaseProvider);
  return TemplatesDao(db).getAll();
});

class TemplatesScreen extends ConsumerWidget {
  const TemplatesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templatesAsync = ref.watch(templatesListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Message Templates'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showTemplateEditor(context, ref, null),
          ),
        ],
      ),
      body: templatesAsync.when(
        data: (templates) {
          if (templates.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: const Icon(Icons.text_snippet_outlined, size: 40, color: AppColors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 16),
                  Text('No templates', style: AppTypography.titleMd),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => _showTemplateEditor(context, ref, null),
                    child: const Text('Create Template'),
                  ),
                ],
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.only(bottom: 16),
            itemCount: templates.length,
            itemBuilder: (context, index) {
              final t = templates[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          if (t.isDefault == 1)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text('Default', style: AppTypography.labelSm.copyWith(color: AppColors.onPrimary)),
                            ),
                          const Spacer(),
                          PopupMenuButton<String>(
                            onSelected: (action) {
                              if (action == 'edit') {
                                _showTemplateEditor(context, ref, t);
                              } else if (action == 'delete') {
                                _deleteTemplate(context, ref, t.id);
                              }
                            },
                            itemBuilder: (_) => [
                              const PopupMenuItem(value: 'edit', child: Text('Edit')),
                              const PopupMenuItem(value: 'delete', child: Text('Delete')),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(t.templateName, style: AppTypography.titleMd),
                      const SizedBox(height: 4),
                      Text(
                        t.templateBody,
                        style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }

  void _deleteTemplate(BuildContext context, WidgetRef ref, int id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Template'),
        content: const Text('Are you sure?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Delete')),
        ],
      ),
    );
    if (confirmed == true) {
      final db = ref.read(appDatabaseProvider);
      await TemplatesDao(db).deleteById(id);
      ref.invalidate(templatesListProvider);
    }
  }

  void _showTemplateEditor(BuildContext context, WidgetRef ref, MessageTemplate? existing) {
    final nameCtrl = TextEditingController(text: existing?.templateName ?? '');
    final bodyCtrl = TextEditingController(text: existing?.templateBody ?? '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: 24, right: 24, top: 24,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(existing == null ? 'New Template' : 'Edit Template', style: AppTypography.titleLg),
            const SizedBox(height: 16),
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Template Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: bodyCtrl,
              decoration: const InputDecoration(
                labelText: 'Template Body',
                hintText: 'Use {contact} {number} {message} {date} {time} {sim} {device} {rule}',
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 8),
            Text(
              'Available: {contact} {number} {message} {date} {time} {sim} {device} {rule}',
              style: AppTypography.labelSm.copyWith(color: AppColors.onSurfaceVariant),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () async {
                  final db = ref.read(appDatabaseProvider);
                  final dao = TemplatesDao(db);
                  if (existing == null) {
                    await dao.insert(MessageTemplatesCompanion.insert(
                      templateName: nameCtrl.text.trim(),
                      templateBody: bodyCtrl.text.trim(),
                      isDefault: const Value(0),
                    ));
                  } else {
                    await dao.updateTemplate(MessageTemplatesCompanion(
                      id: Value(existing.id),
                      templateName: Value(nameCtrl.text.trim()),
                      templateBody: Value(bodyCtrl.text.trim()),
                      isDefault: Value(existing.isDefault),
                    ));
                  }
                  if (ctx.mounted) Navigator.pop(ctx);
                  ref.invalidate(templatesListProvider);
                },
                child: Text(existing == null ? 'Create' : 'Save'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
