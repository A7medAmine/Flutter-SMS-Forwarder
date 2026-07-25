import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/daos.dart';
import '../../../core/theme/app_colors.dart';

class RuleEditorScreen extends ConsumerStatefulWidget {
  final int? ruleId;
  const RuleEditorScreen({super.key, this.ruleId});

  @override
  ConsumerState<RuleEditorScreen> createState() => _RuleEditorScreenState();
}

class _RuleEditorScreenState extends ConsumerState<RuleEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _keywordsCtrl;
  late final TextEditingController _regexCtrl;
  late final TextEditingController _otpDigitsCtrl;
  late final TextEditingController _priorityCtrl;

  String _mode = 'forwardAll';
  int _destinationMask = 0;
  String _simSlot = '';
  String _timeStart = '';
  String _timeEnd = '';
  final Set<String> _weekdays = {};
  final List<String> _selectedContacts = [];
  int? _selectedTemplateId;
  bool _isLoading = false;
  bool _isNew = true;

  final _weekdayOptions = [
    ('mon', 'Mon'), ('tue', 'Tue'), ('wed', 'Wed'),
    ('thu', 'Thu'), ('fri', 'Fri'), ('sat', 'Sat'), ('sun', 'Sun'),
  ];

  final _modeOptions = [
    ('forwardAll', 'Forward All'),
    ('onlyContacts', 'Contacts Only'),
    ('ignoreContacts', 'Ignore Contacts'),
    ('otpOnly', 'OTP Detection'),
    ('keywords', 'Keywords'),
    ('regex', 'Regex Pattern'),
  ];

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController();
    _keywordsCtrl = TextEditingController();
    _regexCtrl = TextEditingController();
    _otpDigitsCtrl = TextEditingController();
    _priorityCtrl = TextEditingController(text: '100');
    _isNew = widget.ruleId == null;

    if (!_isNew) {
      _loadRule();
    }
  }

  Future<void> _loadRule() async {
    setState(() => _isLoading = true);
    try {
      final db = ref.read(appDatabaseProvider);
      final dao = RulesDao(db);
      final rules = await dao.getAll();
      final rule = rules.where((r) => r.id == widget.ruleId).firstOrNull;
      if (rule != null) {
        _nameCtrl.text = rule.ruleName;
        _mode = rule.mode;
        _destinationMask = rule.destinationMethods;
        _simSlot = rule.allowedSim ?? '';
        _timeStart = rule.timeStart ?? '';
        _timeEnd = rule.timeEnd ?? '';
        _priorityCtrl.text = rule.priority.toString();
        _selectedTemplateId = rule.selectedTemplateId;
        if (rule.keywords != null) _keywordsCtrl.text = rule.keywords!;
        if (rule.regexPattern != null) _regexCtrl.text = rule.regexPattern!;
        if (rule.otpDigitLengths != null) _otpDigitsCtrl.text = rule.otpDigitLengths!;
        if (rule.weekdays != null) {
          _weekdays.addAll(rule.weekdays!.split(',').map((e) => e.trim()));
        }
        if (rule.contactList != null) {
          _selectedContacts.addAll(rule.contactList!.split(',').map((e) => e.trim()));
        }
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _keywordsCtrl.dispose();
    _regexCtrl.dispose();
    _otpDigitsCtrl.dispose();
    _priorityCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      final db = ref.read(appDatabaseProvider);
      final dao = RulesDao(db);
      final now = DateTime.now();

      final nowMs = now.millisecondsSinceEpoch;
      final companion = RulesCompanion(
        ruleName: Value(_nameCtrl.text.trim()),
        mode: Value(_mode),
        isEnabled: Value(_isNew ? 1 : 0),
        priority: Value(int.tryParse(_priorityCtrl.text) ?? 100),
        destinationMethods: Value(_destinationMask),
        allowedSim: _simSlot.isEmpty ? const Value.absent() : Value(_simSlot),
        keywords: _mode == 'keywords' && _keywordsCtrl.text.trim().isNotEmpty
            ? Value(_keywordsCtrl.text.trim()) : const Value.absent(),
        regexPattern: _mode == 'regex' && _regexCtrl.text.trim().isNotEmpty
            ? Value(_regexCtrl.text.trim()) : const Value.absent(),
        otpDigitLengths: _mode == 'otpOnly' && _otpDigitsCtrl.text.trim().isNotEmpty
            ? Value(_otpDigitsCtrl.text.trim()) : const Value.absent(),
        timeStart: _timeStart.isEmpty ? const Value.absent() : Value(_timeStart),
        timeEnd: _timeEnd.isEmpty ? const Value.absent() : Value(_timeEnd),
        weekdays: _weekdays.isEmpty ? const Value.absent() : Value(_weekdays.join(',')),
        contactList: _selectedContacts.isEmpty ? const Value.absent() : Value(_selectedContacts.join(',')),
        selectedTemplateId: _selectedTemplateId != null ? Value(_selectedTemplateId!) : const Value.absent(),
        createdAt: Value(nowMs),
        updatedAt: Value(nowMs),
      );

      if (_isNew) {
        await dao.insert(companion);
      } else if (widget.ruleId != null) {
        await dao.insert(companion.copyWith(id: Value(widget.ruleId!)));
      }

      if (mounted) context.pop();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: AppColors.error),
        );
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text(_isNew ? 'Create Rule' : 'Edit Rule')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(_isNew ? 'Create Rule' : 'Edit Rule'),
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text('Save'),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _sectionHeader('Rule Name'),
            const SizedBox(height: 8),
            TextFormField(
              controller: _nameCtrl,
              decoration: const InputDecoration(
                hintText: 'e.g. Work hours forwarding',
              ),
              validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 24),

            _sectionHeader('Mode'),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _mode,
              decoration: const InputDecoration(
                hintText: 'Select mode',
              ),
              items: _modeOptions.map((m) => DropdownMenuItem(
                value: m.$1,
                child: Text(m.$2),
              )).toList(),
              onChanged: (v) => setState(() => _mode = v!),
            ),
            const SizedBox(height: 24),

            if (_mode == 'onlyContacts' || _mode == 'ignoreContacts') ...[
              _sectionHeader('Contacts'),
              const SizedBox(height: 8),
              _ContactsSelector(
                onChanged: (c) => setState(() => _selectedContacts..add(c)),
              ),
              if (_selectedContacts.isNotEmpty) ...[
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: _selectedContacts.map((c) => Chip(
                    label: Text(c, style: AppTypography.labelSm),
                    deleteIcon: const Icon(Icons.close, size: 16),
                    onDeleted: () => setState(() => _selectedContacts.remove(c)),
                  )).toList(),
                ),
              ],
              const SizedBox(height: 24),
            ],

            if (_mode == 'keywords') ...[
              _sectionHeader('Keywords (comma-separated)'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _keywordsCtrl,
                decoration: const InputDecoration(
                  hintText: 'e.g. urgent, alert, payment',
                ),
              ),
              const SizedBox(height: 24),
            ],

            if (_mode == 'regex') ...[
              _sectionHeader('Regex Pattern'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _regexCtrl,
                decoration: const InputDecoration(
                  hintText: 'e.g. \\d{4}-\\d{4}',
                ),
              ),
              const SizedBox(height: 24),
            ],

            if (_mode == 'otpOnly') ...[
              _sectionHeader('OTP Digit Lengths (comma-separated)'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _otpDigitsCtrl,
                decoration: const InputDecoration(
                  hintText: 'e.g. 4, 6, 8',
                ),
              ),
              const SizedBox(height: 24),
            ],

            _sectionHeader('SIM Slot (optional)'),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _simSlot.isEmpty ? null : _simSlot,
              decoration: const InputDecoration(
                hintText: 'All SIMs',
              ),
              items: [
                const DropdownMenuItem(value: '', child: Text('All SIMs')),
                ...['SIM 1', 'SIM 2'].map((s) => DropdownMenuItem(
                  value: s,
                  child: Text(s),
                )),
              ],
              onChanged: (v) => setState(() => _simSlot = v ?? ''),
            ),
            const SizedBox(height: 24),

            _sectionHeader('Schedule (optional)'),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => _pickTime(context, true),
                    child: InputDecorator(
                      decoration: const InputDecoration(labelText: 'Start Time'),
                      child: Text(_timeStart.isEmpty ? '--:--' : _timeStart),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: InkWell(
                    onTap: () => _pickTime(context, false),
                    child: InputDecorator(
                      decoration: const InputDecoration(labelText: 'End Time'),
                      child: Text(_timeEnd.isEmpty ? '--:--' : _timeEnd),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: _weekdayOptions.map((wd) => FilterChip(
                label: Text(wd.$2, style: AppTypography.labelSm),
                selected: _weekdays.contains(wd.$1),
                onSelected: (sel) {
                  setState(() {
                    if (sel) { _weekdays.add(wd.$1); }
                    else { _weekdays.remove(wd.$1); }
                  });
                },
              )).toList(),
            ),
            const SizedBox(height: 24),

            _sectionHeader('Destinations'),
            const SizedBox(height: 8),
            _DestinationSelector(
              mask: _destinationMask,
              onChanged: (m) => setState(() => _destinationMask = m),
            ),
            const SizedBox(height: 24),

            _sectionHeader('Priority'),
            const SizedBox(height: 8),
            TextFormField(
              controller: _priorityCtrl,
              decoration: const InputDecoration(
                hintText: '100',
                suffixText: 'Higher = earlier',
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 24),

            _sectionHeader('Message Template (optional)'),
            const SizedBox(height: 8),
            _TemplateSelector(
              selectedId: _selectedTemplateId,
              onChanged: (id) => setState(() => _selectedTemplateId = id),
            ),
            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _save,
                icon: const Icon(Icons.save),
                label: Text(_isNew ? 'Create Rule' : 'Save Changes'),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String text) {
    return Text(text, style: AppTypography.labelLg.copyWith(color: AppColors.onSurfaceVariant));
  }

  Future<void> _pickTime(BuildContext context, bool isStart) async {
    final initial = TimeOfDay.now();
    final picked = await showTimePicker(context: context, initialTime: initial);
    if (picked != null) {
      final formatted = '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
      setState(() {
        if (isStart) { _timeStart = formatted; }
        else { _timeEnd = formatted; }
      });
    }
  }
}

class _ContactsSelector extends StatefulWidget {
  final ValueChanged<String> onChanged;
  const _ContactsSelector({required this.onChanged});

  @override
  State<_ContactsSelector> createState() => _ContactsSelectorState();
}

class _ContactsSelectorState extends State<_ContactsSelector> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            controller: _ctrl,
            decoration: const InputDecoration(
              hintText: 'Enter contact name or number',
            ),
          ),
        ),
        const SizedBox(width: 8),
        IconButton(
          icon: const Icon(Icons.person_add_rounded),
          onPressed: () {
            final text = _ctrl.text.trim();
            if (text.isNotEmpty) {
              widget.onChanged(text);
              _ctrl.clear();
            }
          },
        ),
      ],
    );
  }
}

class _DestinationSelector extends StatelessWidget {
  final int mask;
  final ValueChanged<int> onChanged;
  const _DestinationSelector({required this.mask, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CheckboxListTile(
          value: mask & 1 != 0,
          onChanged: (v) => onChanged(v! ? mask | 1 : mask & ~1),
          title: const Text('SMS'),
          subtitle: const Text('Forward via SMS'),
          secondary: const Icon(Icons.sms_outlined),
        ),
        CheckboxListTile(
          value: mask & 2 != 0,
          onChanged: (v) => onChanged(v! ? mask | 2 : mask & ~2),
          title: const Text('Telegram'),
          subtitle: const Text('Forward via Telegram'),
          secondary: const Icon(Icons.telegram_outlined),
        ),
        CheckboxListTile(
          value: mask & 4 != 0,
          onChanged: (v) => onChanged(v! ? mask | 4 : mask & ~4),
          title: const Text('Email'),
          subtitle: const Text('Forward via Email'),
          secondary: const Icon(Icons.email_outlined),
        ),
      ],
    );
  }
}

class _TemplateSelector extends ConsumerWidget {
  final int? selectedId;
  final ValueChanged<int?> onChanged;
  const _TemplateSelector({required this.selectedId, required this.onChanged});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.read(appDatabaseProvider);
    final dao = TemplatesDao(db);

    return FutureBuilder<List<MessageTemplate>>(
      future: dao.getAll(),
      builder: (context, snapshot) {
        final templates = snapshot.data ?? [];
        return DropdownButtonFormField<int>(
          value: selectedId,
          decoration: const InputDecoration(
            hintText: 'Default template',
          ),
          items: [
            const DropdownMenuItem(value: null, child: Text('Default template')),
            ...templates.map((t) => DropdownMenuItem(
              value: t.id,
              child: Text(t.templateName),
            )),
          ],
          onChanged: onChanged,
        );
      },
    );
  }
}
