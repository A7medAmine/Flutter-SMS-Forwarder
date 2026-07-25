// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class Settings extends Table with TableInfo<Settings, Setting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Settings(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _settingKeyMeta = const VerificationMeta(
    'settingKey',
  );
  late final GeneratedColumn<String> settingKey = GeneratedColumn<String>(
    'setting_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [settingKey, value, type];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<Setting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('setting_key')) {
      context.handle(
        _settingKeyMeta,
        settingKey.isAcceptableOrUnknown(data['setting_key']!, _settingKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_settingKeyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {settingKey};
  @override
  Setting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Setting(
      settingKey:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}setting_key'],
          )!,
      value:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}value'],
          )!,
      type:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}type'],
          )!,
    );
  }

  @override
  Settings createAlias(String alias) {
    return Settings(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class Setting extends DataClass implements Insertable<Setting> {
  final String settingKey;
  final String value;
  final String type;
  const Setting({
    required this.settingKey,
    required this.value,
    required this.type,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['setting_key'] = Variable<String>(settingKey);
    map['value'] = Variable<String>(value);
    map['type'] = Variable<String>(type);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(
      settingKey: Value(settingKey),
      value: Value(value),
      type: Value(type),
    );
  }

  factory Setting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Setting(
      settingKey: serializer.fromJson<String>(json['setting_key']),
      value: serializer.fromJson<String>(json['value']),
      type: serializer.fromJson<String>(json['type']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'setting_key': serializer.toJson<String>(settingKey),
      'value': serializer.toJson<String>(value),
      'type': serializer.toJson<String>(type),
    };
  }

  Setting copyWith({String? settingKey, String? value, String? type}) =>
      Setting(
        settingKey: settingKey ?? this.settingKey,
        value: value ?? this.value,
        type: type ?? this.type,
      );
  Setting copyWithCompanion(SettingsCompanion data) {
    return Setting(
      settingKey:
          data.settingKey.present ? data.settingKey.value : this.settingKey,
      value: data.value.present ? data.value.value : this.value,
      type: data.type.present ? data.type.value : this.type,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Setting(')
          ..write('settingKey: $settingKey, ')
          ..write('value: $value, ')
          ..write('type: $type')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(settingKey, value, type);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Setting &&
          other.settingKey == this.settingKey &&
          other.value == this.value &&
          other.type == this.type);
}

class SettingsCompanion extends UpdateCompanion<Setting> {
  final Value<String> settingKey;
  final Value<String> value;
  final Value<String> type;
  final Value<int> rowid;
  const SettingsCompanion({
    this.settingKey = const Value.absent(),
    this.value = const Value.absent(),
    this.type = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsCompanion.insert({
    required String settingKey,
    required String value,
    required String type,
    this.rowid = const Value.absent(),
  }) : settingKey = Value(settingKey),
       value = Value(value),
       type = Value(type);
  static Insertable<Setting> custom({
    Expression<String>? settingKey,
    Expression<String>? value,
    Expression<String>? type,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (settingKey != null) 'setting_key': settingKey,
      if (value != null) 'value': value,
      if (type != null) 'type': type,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsCompanion copyWith({
    Value<String>? settingKey,
    Value<String>? value,
    Value<String>? type,
    Value<int>? rowid,
  }) {
    return SettingsCompanion(
      settingKey: settingKey ?? this.settingKey,
      value: value ?? this.value,
      type: type ?? this.type,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (settingKey.present) {
      map['setting_key'] = Variable<String>(settingKey.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('settingKey: $settingKey, ')
          ..write('value: $value, ')
          ..write('type: $type, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Rules extends Table with TableInfo<Rules, Rule> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Rules(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _isEnabledMeta = const VerificationMeta(
    'isEnabled',
  );
  late final GeneratedColumn<int> isEnabled = GeneratedColumn<int>(
    'is_enabled',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 1',
    defaultValue: const CustomExpression('1'),
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _ruleNameMeta = const VerificationMeta(
    'ruleName',
  );
  late final GeneratedColumn<String> ruleName = GeneratedColumn<String>(
    'rule_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _keywordsMeta = const VerificationMeta(
    'keywords',
  );
  late final GeneratedColumn<String> keywords = GeneratedColumn<String>(
    'keywords',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _regexPatternMeta = const VerificationMeta(
    'regexPattern',
  );
  late final GeneratedColumn<String> regexPattern = GeneratedColumn<String>(
    'regex_pattern',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _contactListMeta = const VerificationMeta(
    'contactList',
  );
  late final GeneratedColumn<String> contactList = GeneratedColumn<String>(
    'contact_list',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _allowedSimMeta = const VerificationMeta(
    'allowedSim',
  );
  late final GeneratedColumn<String> allowedSim = GeneratedColumn<String>(
    'allowed_sim',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _timeStartMeta = const VerificationMeta(
    'timeStart',
  );
  late final GeneratedColumn<String> timeStart = GeneratedColumn<String>(
    'time_start',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _timeEndMeta = const VerificationMeta(
    'timeEnd',
  );
  late final GeneratedColumn<String> timeEnd = GeneratedColumn<String>(
    'time_end',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _weekdaysMeta = const VerificationMeta(
    'weekdays',
  );
  late final GeneratedColumn<String> weekdays = GeneratedColumn<String>(
    'weekdays',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _otpDigitLengthsMeta = const VerificationMeta(
    'otpDigitLengths',
  );
  late final GeneratedColumn<String> otpDigitLengths = GeneratedColumn<String>(
    'otp_digit_lengths',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _selectedTemplateIdMeta =
      const VerificationMeta('selectedTemplateId');
  late final GeneratedColumn<int> selectedTemplateId = GeneratedColumn<int>(
    'selected_template_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _destinationMethodsMeta =
      const VerificationMeta('destinationMethods');
  late final GeneratedColumn<int> destinationMethods = GeneratedColumn<int>(
    'destination_methods',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    isEnabled,
    priority,
    ruleName,
    mode,
    keywords,
    regexPattern,
    contactList,
    allowedSim,
    timeStart,
    timeEnd,
    weekdays,
    otpDigitLengths,
    selectedTemplateId,
    destinationMethods,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rules';
  @override
  VerificationContext validateIntegrity(
    Insertable<Rule> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('is_enabled')) {
      context.handle(
        _isEnabledMeta,
        isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    }
    if (data.containsKey('rule_name')) {
      context.handle(
        _ruleNameMeta,
        ruleName.isAcceptableOrUnknown(data['rule_name']!, _ruleNameMeta),
      );
    } else if (isInserting) {
      context.missing(_ruleNameMeta);
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('keywords')) {
      context.handle(
        _keywordsMeta,
        keywords.isAcceptableOrUnknown(data['keywords']!, _keywordsMeta),
      );
    }
    if (data.containsKey('regex_pattern')) {
      context.handle(
        _regexPatternMeta,
        regexPattern.isAcceptableOrUnknown(
          data['regex_pattern']!,
          _regexPatternMeta,
        ),
      );
    }
    if (data.containsKey('contact_list')) {
      context.handle(
        _contactListMeta,
        contactList.isAcceptableOrUnknown(
          data['contact_list']!,
          _contactListMeta,
        ),
      );
    }
    if (data.containsKey('allowed_sim')) {
      context.handle(
        _allowedSimMeta,
        allowedSim.isAcceptableOrUnknown(data['allowed_sim']!, _allowedSimMeta),
      );
    }
    if (data.containsKey('time_start')) {
      context.handle(
        _timeStartMeta,
        timeStart.isAcceptableOrUnknown(data['time_start']!, _timeStartMeta),
      );
    }
    if (data.containsKey('time_end')) {
      context.handle(
        _timeEndMeta,
        timeEnd.isAcceptableOrUnknown(data['time_end']!, _timeEndMeta),
      );
    }
    if (data.containsKey('weekdays')) {
      context.handle(
        _weekdaysMeta,
        weekdays.isAcceptableOrUnknown(data['weekdays']!, _weekdaysMeta),
      );
    }
    if (data.containsKey('otp_digit_lengths')) {
      context.handle(
        _otpDigitLengthsMeta,
        otpDigitLengths.isAcceptableOrUnknown(
          data['otp_digit_lengths']!,
          _otpDigitLengthsMeta,
        ),
      );
    }
    if (data.containsKey('selected_template_id')) {
      context.handle(
        _selectedTemplateIdMeta,
        selectedTemplateId.isAcceptableOrUnknown(
          data['selected_template_id']!,
          _selectedTemplateIdMeta,
        ),
      );
    }
    if (data.containsKey('destination_methods')) {
      context.handle(
        _destinationMethodsMeta,
        destinationMethods.isAcceptableOrUnknown(
          data['destination_methods']!,
          _destinationMethodsMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Rule map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Rule(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      isEnabled:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}is_enabled'],
          )!,
      priority:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}priority'],
          )!,
      ruleName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}rule_name'],
          )!,
      mode:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}mode'],
          )!,
      keywords: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}keywords'],
      ),
      regexPattern: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}regex_pattern'],
      ),
      contactList: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_list'],
      ),
      allowedSim: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allowed_sim'],
      ),
      timeStart: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}time_start'],
      ),
      timeEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}time_end'],
      ),
      weekdays: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weekdays'],
      ),
      otpDigitLengths: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}otp_digit_lengths'],
      ),
      selectedTemplateId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}selected_template_id'],
      ),
      destinationMethods:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}destination_methods'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}created_at'],
          )!,
      updatedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}updated_at'],
          )!,
    );
  }

  @override
  Rules createAlias(String alias) {
    return Rules(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class Rule extends DataClass implements Insertable<Rule> {
  final int id;
  final int isEnabled;
  final int priority;
  final String ruleName;
  final String mode;
  final String? keywords;
  final String? regexPattern;
  final String? contactList;
  final String? allowedSim;
  final String? timeStart;
  final String? timeEnd;
  final String? weekdays;
  final String? otpDigitLengths;
  final int? selectedTemplateId;
  final int destinationMethods;
  final int createdAt;
  final int updatedAt;
  const Rule({
    required this.id,
    required this.isEnabled,
    required this.priority,
    required this.ruleName,
    required this.mode,
    this.keywords,
    this.regexPattern,
    this.contactList,
    this.allowedSim,
    this.timeStart,
    this.timeEnd,
    this.weekdays,
    this.otpDigitLengths,
    this.selectedTemplateId,
    required this.destinationMethods,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['is_enabled'] = Variable<int>(isEnabled);
    map['priority'] = Variable<int>(priority);
    map['rule_name'] = Variable<String>(ruleName);
    map['mode'] = Variable<String>(mode);
    if (!nullToAbsent || keywords != null) {
      map['keywords'] = Variable<String>(keywords);
    }
    if (!nullToAbsent || regexPattern != null) {
      map['regex_pattern'] = Variable<String>(regexPattern);
    }
    if (!nullToAbsent || contactList != null) {
      map['contact_list'] = Variable<String>(contactList);
    }
    if (!nullToAbsent || allowedSim != null) {
      map['allowed_sim'] = Variable<String>(allowedSim);
    }
    if (!nullToAbsent || timeStart != null) {
      map['time_start'] = Variable<String>(timeStart);
    }
    if (!nullToAbsent || timeEnd != null) {
      map['time_end'] = Variable<String>(timeEnd);
    }
    if (!nullToAbsent || weekdays != null) {
      map['weekdays'] = Variable<String>(weekdays);
    }
    if (!nullToAbsent || otpDigitLengths != null) {
      map['otp_digit_lengths'] = Variable<String>(otpDigitLengths);
    }
    if (!nullToAbsent || selectedTemplateId != null) {
      map['selected_template_id'] = Variable<int>(selectedTemplateId);
    }
    map['destination_methods'] = Variable<int>(destinationMethods);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  RulesCompanion toCompanion(bool nullToAbsent) {
    return RulesCompanion(
      id: Value(id),
      isEnabled: Value(isEnabled),
      priority: Value(priority),
      ruleName: Value(ruleName),
      mode: Value(mode),
      keywords:
          keywords == null && nullToAbsent
              ? const Value.absent()
              : Value(keywords),
      regexPattern:
          regexPattern == null && nullToAbsent
              ? const Value.absent()
              : Value(regexPattern),
      contactList:
          contactList == null && nullToAbsent
              ? const Value.absent()
              : Value(contactList),
      allowedSim:
          allowedSim == null && nullToAbsent
              ? const Value.absent()
              : Value(allowedSim),
      timeStart:
          timeStart == null && nullToAbsent
              ? const Value.absent()
              : Value(timeStart),
      timeEnd:
          timeEnd == null && nullToAbsent
              ? const Value.absent()
              : Value(timeEnd),
      weekdays:
          weekdays == null && nullToAbsent
              ? const Value.absent()
              : Value(weekdays),
      otpDigitLengths:
          otpDigitLengths == null && nullToAbsent
              ? const Value.absent()
              : Value(otpDigitLengths),
      selectedTemplateId:
          selectedTemplateId == null && nullToAbsent
              ? const Value.absent()
              : Value(selectedTemplateId),
      destinationMethods: Value(destinationMethods),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Rule.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Rule(
      id: serializer.fromJson<int>(json['id']),
      isEnabled: serializer.fromJson<int>(json['is_enabled']),
      priority: serializer.fromJson<int>(json['priority']),
      ruleName: serializer.fromJson<String>(json['rule_name']),
      mode: serializer.fromJson<String>(json['mode']),
      keywords: serializer.fromJson<String?>(json['keywords']),
      regexPattern: serializer.fromJson<String?>(json['regex_pattern']),
      contactList: serializer.fromJson<String?>(json['contact_list']),
      allowedSim: serializer.fromJson<String?>(json['allowed_sim']),
      timeStart: serializer.fromJson<String?>(json['time_start']),
      timeEnd: serializer.fromJson<String?>(json['time_end']),
      weekdays: serializer.fromJson<String?>(json['weekdays']),
      otpDigitLengths: serializer.fromJson<String?>(json['otp_digit_lengths']),
      selectedTemplateId: serializer.fromJson<int?>(
        json['selected_template_id'],
      ),
      destinationMethods: serializer.fromJson<int>(json['destination_methods']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'is_enabled': serializer.toJson<int>(isEnabled),
      'priority': serializer.toJson<int>(priority),
      'rule_name': serializer.toJson<String>(ruleName),
      'mode': serializer.toJson<String>(mode),
      'keywords': serializer.toJson<String?>(keywords),
      'regex_pattern': serializer.toJson<String?>(regexPattern),
      'contact_list': serializer.toJson<String?>(contactList),
      'allowed_sim': serializer.toJson<String?>(allowedSim),
      'time_start': serializer.toJson<String?>(timeStart),
      'time_end': serializer.toJson<String?>(timeEnd),
      'weekdays': serializer.toJson<String?>(weekdays),
      'otp_digit_lengths': serializer.toJson<String?>(otpDigitLengths),
      'selected_template_id': serializer.toJson<int?>(selectedTemplateId),
      'destination_methods': serializer.toJson<int>(destinationMethods),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  Rule copyWith({
    int? id,
    int? isEnabled,
    int? priority,
    String? ruleName,
    String? mode,
    Value<String?> keywords = const Value.absent(),
    Value<String?> regexPattern = const Value.absent(),
    Value<String?> contactList = const Value.absent(),
    Value<String?> allowedSim = const Value.absent(),
    Value<String?> timeStart = const Value.absent(),
    Value<String?> timeEnd = const Value.absent(),
    Value<String?> weekdays = const Value.absent(),
    Value<String?> otpDigitLengths = const Value.absent(),
    Value<int?> selectedTemplateId = const Value.absent(),
    int? destinationMethods,
    int? createdAt,
    int? updatedAt,
  }) => Rule(
    id: id ?? this.id,
    isEnabled: isEnabled ?? this.isEnabled,
    priority: priority ?? this.priority,
    ruleName: ruleName ?? this.ruleName,
    mode: mode ?? this.mode,
    keywords: keywords.present ? keywords.value : this.keywords,
    regexPattern: regexPattern.present ? regexPattern.value : this.regexPattern,
    contactList: contactList.present ? contactList.value : this.contactList,
    allowedSim: allowedSim.present ? allowedSim.value : this.allowedSim,
    timeStart: timeStart.present ? timeStart.value : this.timeStart,
    timeEnd: timeEnd.present ? timeEnd.value : this.timeEnd,
    weekdays: weekdays.present ? weekdays.value : this.weekdays,
    otpDigitLengths:
        otpDigitLengths.present ? otpDigitLengths.value : this.otpDigitLengths,
    selectedTemplateId:
        selectedTemplateId.present
            ? selectedTemplateId.value
            : this.selectedTemplateId,
    destinationMethods: destinationMethods ?? this.destinationMethods,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Rule copyWithCompanion(RulesCompanion data) {
    return Rule(
      id: data.id.present ? data.id.value : this.id,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
      priority: data.priority.present ? data.priority.value : this.priority,
      ruleName: data.ruleName.present ? data.ruleName.value : this.ruleName,
      mode: data.mode.present ? data.mode.value : this.mode,
      keywords: data.keywords.present ? data.keywords.value : this.keywords,
      regexPattern:
          data.regexPattern.present
              ? data.regexPattern.value
              : this.regexPattern,
      contactList:
          data.contactList.present ? data.contactList.value : this.contactList,
      allowedSim:
          data.allowedSim.present ? data.allowedSim.value : this.allowedSim,
      timeStart: data.timeStart.present ? data.timeStart.value : this.timeStart,
      timeEnd: data.timeEnd.present ? data.timeEnd.value : this.timeEnd,
      weekdays: data.weekdays.present ? data.weekdays.value : this.weekdays,
      otpDigitLengths:
          data.otpDigitLengths.present
              ? data.otpDigitLengths.value
              : this.otpDigitLengths,
      selectedTemplateId:
          data.selectedTemplateId.present
              ? data.selectedTemplateId.value
              : this.selectedTemplateId,
      destinationMethods:
          data.destinationMethods.present
              ? data.destinationMethods.value
              : this.destinationMethods,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Rule(')
          ..write('id: $id, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('priority: $priority, ')
          ..write('ruleName: $ruleName, ')
          ..write('mode: $mode, ')
          ..write('keywords: $keywords, ')
          ..write('regexPattern: $regexPattern, ')
          ..write('contactList: $contactList, ')
          ..write('allowedSim: $allowedSim, ')
          ..write('timeStart: $timeStart, ')
          ..write('timeEnd: $timeEnd, ')
          ..write('weekdays: $weekdays, ')
          ..write('otpDigitLengths: $otpDigitLengths, ')
          ..write('selectedTemplateId: $selectedTemplateId, ')
          ..write('destinationMethods: $destinationMethods, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    isEnabled,
    priority,
    ruleName,
    mode,
    keywords,
    regexPattern,
    contactList,
    allowedSim,
    timeStart,
    timeEnd,
    weekdays,
    otpDigitLengths,
    selectedTemplateId,
    destinationMethods,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Rule &&
          other.id == this.id &&
          other.isEnabled == this.isEnabled &&
          other.priority == this.priority &&
          other.ruleName == this.ruleName &&
          other.mode == this.mode &&
          other.keywords == this.keywords &&
          other.regexPattern == this.regexPattern &&
          other.contactList == this.contactList &&
          other.allowedSim == this.allowedSim &&
          other.timeStart == this.timeStart &&
          other.timeEnd == this.timeEnd &&
          other.weekdays == this.weekdays &&
          other.otpDigitLengths == this.otpDigitLengths &&
          other.selectedTemplateId == this.selectedTemplateId &&
          other.destinationMethods == this.destinationMethods &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class RulesCompanion extends UpdateCompanion<Rule> {
  final Value<int> id;
  final Value<int> isEnabled;
  final Value<int> priority;
  final Value<String> ruleName;
  final Value<String> mode;
  final Value<String?> keywords;
  final Value<String?> regexPattern;
  final Value<String?> contactList;
  final Value<String?> allowedSim;
  final Value<String?> timeStart;
  final Value<String?> timeEnd;
  final Value<String?> weekdays;
  final Value<String?> otpDigitLengths;
  final Value<int?> selectedTemplateId;
  final Value<int> destinationMethods;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  const RulesCompanion({
    this.id = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.priority = const Value.absent(),
    this.ruleName = const Value.absent(),
    this.mode = const Value.absent(),
    this.keywords = const Value.absent(),
    this.regexPattern = const Value.absent(),
    this.contactList = const Value.absent(),
    this.allowedSim = const Value.absent(),
    this.timeStart = const Value.absent(),
    this.timeEnd = const Value.absent(),
    this.weekdays = const Value.absent(),
    this.otpDigitLengths = const Value.absent(),
    this.selectedTemplateId = const Value.absent(),
    this.destinationMethods = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  RulesCompanion.insert({
    this.id = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.priority = const Value.absent(),
    required String ruleName,
    required String mode,
    this.keywords = const Value.absent(),
    this.regexPattern = const Value.absent(),
    this.contactList = const Value.absent(),
    this.allowedSim = const Value.absent(),
    this.timeStart = const Value.absent(),
    this.timeEnd = const Value.absent(),
    this.weekdays = const Value.absent(),
    this.otpDigitLengths = const Value.absent(),
    this.selectedTemplateId = const Value.absent(),
    this.destinationMethods = const Value.absent(),
    required int createdAt,
    required int updatedAt,
  }) : ruleName = Value(ruleName),
       mode = Value(mode),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Rule> custom({
    Expression<int>? id,
    Expression<int>? isEnabled,
    Expression<int>? priority,
    Expression<String>? ruleName,
    Expression<String>? mode,
    Expression<String>? keywords,
    Expression<String>? regexPattern,
    Expression<String>? contactList,
    Expression<String>? allowedSim,
    Expression<String>? timeStart,
    Expression<String>? timeEnd,
    Expression<String>? weekdays,
    Expression<String>? otpDigitLengths,
    Expression<int>? selectedTemplateId,
    Expression<int>? destinationMethods,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (isEnabled != null) 'is_enabled': isEnabled,
      if (priority != null) 'priority': priority,
      if (ruleName != null) 'rule_name': ruleName,
      if (mode != null) 'mode': mode,
      if (keywords != null) 'keywords': keywords,
      if (regexPattern != null) 'regex_pattern': regexPattern,
      if (contactList != null) 'contact_list': contactList,
      if (allowedSim != null) 'allowed_sim': allowedSim,
      if (timeStart != null) 'time_start': timeStart,
      if (timeEnd != null) 'time_end': timeEnd,
      if (weekdays != null) 'weekdays': weekdays,
      if (otpDigitLengths != null) 'otp_digit_lengths': otpDigitLengths,
      if (selectedTemplateId != null)
        'selected_template_id': selectedTemplateId,
      if (destinationMethods != null) 'destination_methods': destinationMethods,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  RulesCompanion copyWith({
    Value<int>? id,
    Value<int>? isEnabled,
    Value<int>? priority,
    Value<String>? ruleName,
    Value<String>? mode,
    Value<String?>? keywords,
    Value<String?>? regexPattern,
    Value<String?>? contactList,
    Value<String?>? allowedSim,
    Value<String?>? timeStart,
    Value<String?>? timeEnd,
    Value<String?>? weekdays,
    Value<String?>? otpDigitLengths,
    Value<int?>? selectedTemplateId,
    Value<int>? destinationMethods,
    Value<int>? createdAt,
    Value<int>? updatedAt,
  }) {
    return RulesCompanion(
      id: id ?? this.id,
      isEnabled: isEnabled ?? this.isEnabled,
      priority: priority ?? this.priority,
      ruleName: ruleName ?? this.ruleName,
      mode: mode ?? this.mode,
      keywords: keywords ?? this.keywords,
      regexPattern: regexPattern ?? this.regexPattern,
      contactList: contactList ?? this.contactList,
      allowedSim: allowedSim ?? this.allowedSim,
      timeStart: timeStart ?? this.timeStart,
      timeEnd: timeEnd ?? this.timeEnd,
      weekdays: weekdays ?? this.weekdays,
      otpDigitLengths: otpDigitLengths ?? this.otpDigitLengths,
      selectedTemplateId: selectedTemplateId ?? this.selectedTemplateId,
      destinationMethods: destinationMethods ?? this.destinationMethods,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<int>(isEnabled.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    if (ruleName.present) {
      map['rule_name'] = Variable<String>(ruleName.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (keywords.present) {
      map['keywords'] = Variable<String>(keywords.value);
    }
    if (regexPattern.present) {
      map['regex_pattern'] = Variable<String>(regexPattern.value);
    }
    if (contactList.present) {
      map['contact_list'] = Variable<String>(contactList.value);
    }
    if (allowedSim.present) {
      map['allowed_sim'] = Variable<String>(allowedSim.value);
    }
    if (timeStart.present) {
      map['time_start'] = Variable<String>(timeStart.value);
    }
    if (timeEnd.present) {
      map['time_end'] = Variable<String>(timeEnd.value);
    }
    if (weekdays.present) {
      map['weekdays'] = Variable<String>(weekdays.value);
    }
    if (otpDigitLengths.present) {
      map['otp_digit_lengths'] = Variable<String>(otpDigitLengths.value);
    }
    if (selectedTemplateId.present) {
      map['selected_template_id'] = Variable<int>(selectedTemplateId.value);
    }
    if (destinationMethods.present) {
      map['destination_methods'] = Variable<int>(destinationMethods.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RulesCompanion(')
          ..write('id: $id, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('priority: $priority, ')
          ..write('ruleName: $ruleName, ')
          ..write('mode: $mode, ')
          ..write('keywords: $keywords, ')
          ..write('regexPattern: $regexPattern, ')
          ..write('contactList: $contactList, ')
          ..write('allowedSim: $allowedSim, ')
          ..write('timeStart: $timeStart, ')
          ..write('timeEnd: $timeEnd, ')
          ..write('weekdays: $weekdays, ')
          ..write('otpDigitLengths: $otpDigitLengths, ')
          ..write('selectedTemplateId: $selectedTemplateId, ')
          ..write('destinationMethods: $destinationMethods, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class ForwardQueue extends Table
    with TableInfo<ForwardQueue, ForwardQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ForwardQueue(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _smsReferenceMeta = const VerificationMeta(
    'smsReference',
  );
  late final GeneratedColumn<int> smsReference = GeneratedColumn<int>(
    'sms_reference',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _destinationMethodMeta = const VerificationMeta(
    'destinationMethod',
  );
  late final GeneratedColumn<String> destinationMethod =
      GeneratedColumn<String>(
        'destination_method',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      );
  static const VerificationMeta _payloadDataMeta = const VerificationMeta(
    'payloadData',
  );
  late final GeneratedColumn<String> payloadData = GeneratedColumn<String>(
    'payload_data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _queueStatusMeta = const VerificationMeta(
    'queueStatus',
  );
  late final GeneratedColumn<String> queueStatus = GeneratedColumn<String>(
    'queue_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _retryCountMeta = const VerificationMeta(
    'retryCount',
  );
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
    'retry_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _nextRetryAtMeta = const VerificationMeta(
    'nextRetryAt',
  );
  late final GeneratedColumn<int> nextRetryAt = GeneratedColumn<int>(
    'next_retry_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    smsReference,
    destinationMethod,
    payloadData,
    queueStatus,
    retryCount,
    nextRetryAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'forward_queue';
  @override
  VerificationContext validateIntegrity(
    Insertable<ForwardQueueData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sms_reference')) {
      context.handle(
        _smsReferenceMeta,
        smsReference.isAcceptableOrUnknown(
          data['sms_reference']!,
          _smsReferenceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_smsReferenceMeta);
    }
    if (data.containsKey('destination_method')) {
      context.handle(
        _destinationMethodMeta,
        destinationMethod.isAcceptableOrUnknown(
          data['destination_method']!,
          _destinationMethodMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_destinationMethodMeta);
    }
    if (data.containsKey('payload_data')) {
      context.handle(
        _payloadDataMeta,
        payloadData.isAcceptableOrUnknown(
          data['payload_data']!,
          _payloadDataMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadDataMeta);
    }
    if (data.containsKey('queue_status')) {
      context.handle(
        _queueStatusMeta,
        queueStatus.isAcceptableOrUnknown(
          data['queue_status']!,
          _queueStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_queueStatusMeta);
    }
    if (data.containsKey('retry_count')) {
      context.handle(
        _retryCountMeta,
        retryCount.isAcceptableOrUnknown(data['retry_count']!, _retryCountMeta),
      );
    }
    if (data.containsKey('next_retry_at')) {
      context.handle(
        _nextRetryAtMeta,
        nextRetryAt.isAcceptableOrUnknown(
          data['next_retry_at']!,
          _nextRetryAtMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ForwardQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ForwardQueueData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      smsReference:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}sms_reference'],
          )!,
      destinationMethod:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}destination_method'],
          )!,
      payloadData:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}payload_data'],
          )!,
      queueStatus:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}queue_status'],
          )!,
      retryCount:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}retry_count'],
          )!,
      nextRetryAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_retry_at'],
      ),
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}created_at'],
          )!,
    );
  }

  @override
  ForwardQueue createAlias(String alias) {
    return ForwardQueue(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class ForwardQueueData extends DataClass
    implements Insertable<ForwardQueueData> {
  final int id;
  final int smsReference;
  final String destinationMethod;
  final String payloadData;
  final String queueStatus;
  final int retryCount;
  final int? nextRetryAt;
  final int createdAt;
  const ForwardQueueData({
    required this.id,
    required this.smsReference,
    required this.destinationMethod,
    required this.payloadData,
    required this.queueStatus,
    required this.retryCount,
    this.nextRetryAt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['sms_reference'] = Variable<int>(smsReference);
    map['destination_method'] = Variable<String>(destinationMethod);
    map['payload_data'] = Variable<String>(payloadData);
    map['queue_status'] = Variable<String>(queueStatus);
    map['retry_count'] = Variable<int>(retryCount);
    if (!nullToAbsent || nextRetryAt != null) {
      map['next_retry_at'] = Variable<int>(nextRetryAt);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  ForwardQueueCompanion toCompanion(bool nullToAbsent) {
    return ForwardQueueCompanion(
      id: Value(id),
      smsReference: Value(smsReference),
      destinationMethod: Value(destinationMethod),
      payloadData: Value(payloadData),
      queueStatus: Value(queueStatus),
      retryCount: Value(retryCount),
      nextRetryAt:
          nextRetryAt == null && nullToAbsent
              ? const Value.absent()
              : Value(nextRetryAt),
      createdAt: Value(createdAt),
    );
  }

  factory ForwardQueueData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ForwardQueueData(
      id: serializer.fromJson<int>(json['id']),
      smsReference: serializer.fromJson<int>(json['sms_reference']),
      destinationMethod: serializer.fromJson<String>(
        json['destination_method'],
      ),
      payloadData: serializer.fromJson<String>(json['payload_data']),
      queueStatus: serializer.fromJson<String>(json['queue_status']),
      retryCount: serializer.fromJson<int>(json['retry_count']),
      nextRetryAt: serializer.fromJson<int?>(json['next_retry_at']),
      createdAt: serializer.fromJson<int>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sms_reference': serializer.toJson<int>(smsReference),
      'destination_method': serializer.toJson<String>(destinationMethod),
      'payload_data': serializer.toJson<String>(payloadData),
      'queue_status': serializer.toJson<String>(queueStatus),
      'retry_count': serializer.toJson<int>(retryCount),
      'next_retry_at': serializer.toJson<int?>(nextRetryAt),
      'created_at': serializer.toJson<int>(createdAt),
    };
  }

  ForwardQueueData copyWith({
    int? id,
    int? smsReference,
    String? destinationMethod,
    String? payloadData,
    String? queueStatus,
    int? retryCount,
    Value<int?> nextRetryAt = const Value.absent(),
    int? createdAt,
  }) => ForwardQueueData(
    id: id ?? this.id,
    smsReference: smsReference ?? this.smsReference,
    destinationMethod: destinationMethod ?? this.destinationMethod,
    payloadData: payloadData ?? this.payloadData,
    queueStatus: queueStatus ?? this.queueStatus,
    retryCount: retryCount ?? this.retryCount,
    nextRetryAt: nextRetryAt.present ? nextRetryAt.value : this.nextRetryAt,
    createdAt: createdAt ?? this.createdAt,
  );
  ForwardQueueData copyWithCompanion(ForwardQueueCompanion data) {
    return ForwardQueueData(
      id: data.id.present ? data.id.value : this.id,
      smsReference:
          data.smsReference.present
              ? data.smsReference.value
              : this.smsReference,
      destinationMethod:
          data.destinationMethod.present
              ? data.destinationMethod.value
              : this.destinationMethod,
      payloadData:
          data.payloadData.present ? data.payloadData.value : this.payloadData,
      queueStatus:
          data.queueStatus.present ? data.queueStatus.value : this.queueStatus,
      retryCount:
          data.retryCount.present ? data.retryCount.value : this.retryCount,
      nextRetryAt:
          data.nextRetryAt.present ? data.nextRetryAt.value : this.nextRetryAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ForwardQueueData(')
          ..write('id: $id, ')
          ..write('smsReference: $smsReference, ')
          ..write('destinationMethod: $destinationMethod, ')
          ..write('payloadData: $payloadData, ')
          ..write('queueStatus: $queueStatus, ')
          ..write('retryCount: $retryCount, ')
          ..write('nextRetryAt: $nextRetryAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    smsReference,
    destinationMethod,
    payloadData,
    queueStatus,
    retryCount,
    nextRetryAt,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ForwardQueueData &&
          other.id == this.id &&
          other.smsReference == this.smsReference &&
          other.destinationMethod == this.destinationMethod &&
          other.payloadData == this.payloadData &&
          other.queueStatus == this.queueStatus &&
          other.retryCount == this.retryCount &&
          other.nextRetryAt == this.nextRetryAt &&
          other.createdAt == this.createdAt);
}

class ForwardQueueCompanion extends UpdateCompanion<ForwardQueueData> {
  final Value<int> id;
  final Value<int> smsReference;
  final Value<String> destinationMethod;
  final Value<String> payloadData;
  final Value<String> queueStatus;
  final Value<int> retryCount;
  final Value<int?> nextRetryAt;
  final Value<int> createdAt;
  const ForwardQueueCompanion({
    this.id = const Value.absent(),
    this.smsReference = const Value.absent(),
    this.destinationMethod = const Value.absent(),
    this.payloadData = const Value.absent(),
    this.queueStatus = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.nextRetryAt = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ForwardQueueCompanion.insert({
    this.id = const Value.absent(),
    required int smsReference,
    required String destinationMethod,
    required String payloadData,
    required String queueStatus,
    this.retryCount = const Value.absent(),
    this.nextRetryAt = const Value.absent(),
    required int createdAt,
  }) : smsReference = Value(smsReference),
       destinationMethod = Value(destinationMethod),
       payloadData = Value(payloadData),
       queueStatus = Value(queueStatus),
       createdAt = Value(createdAt);
  static Insertable<ForwardQueueData> custom({
    Expression<int>? id,
    Expression<int>? smsReference,
    Expression<String>? destinationMethod,
    Expression<String>? payloadData,
    Expression<String>? queueStatus,
    Expression<int>? retryCount,
    Expression<int>? nextRetryAt,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (smsReference != null) 'sms_reference': smsReference,
      if (destinationMethod != null) 'destination_method': destinationMethod,
      if (payloadData != null) 'payload_data': payloadData,
      if (queueStatus != null) 'queue_status': queueStatus,
      if (retryCount != null) 'retry_count': retryCount,
      if (nextRetryAt != null) 'next_retry_at': nextRetryAt,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ForwardQueueCompanion copyWith({
    Value<int>? id,
    Value<int>? smsReference,
    Value<String>? destinationMethod,
    Value<String>? payloadData,
    Value<String>? queueStatus,
    Value<int>? retryCount,
    Value<int?>? nextRetryAt,
    Value<int>? createdAt,
  }) {
    return ForwardQueueCompanion(
      id: id ?? this.id,
      smsReference: smsReference ?? this.smsReference,
      destinationMethod: destinationMethod ?? this.destinationMethod,
      payloadData: payloadData ?? this.payloadData,
      queueStatus: queueStatus ?? this.queueStatus,
      retryCount: retryCount ?? this.retryCount,
      nextRetryAt: nextRetryAt ?? this.nextRetryAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (smsReference.present) {
      map['sms_reference'] = Variable<int>(smsReference.value);
    }
    if (destinationMethod.present) {
      map['destination_method'] = Variable<String>(destinationMethod.value);
    }
    if (payloadData.present) {
      map['payload_data'] = Variable<String>(payloadData.value);
    }
    if (queueStatus.present) {
      map['queue_status'] = Variable<String>(queueStatus.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (nextRetryAt.present) {
      map['next_retry_at'] = Variable<int>(nextRetryAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ForwardQueueCompanion(')
          ..write('id: $id, ')
          ..write('smsReference: $smsReference, ')
          ..write('destinationMethod: $destinationMethod, ')
          ..write('payloadData: $payloadData, ')
          ..write('queueStatus: $queueStatus, ')
          ..write('retryCount: $retryCount, ')
          ..write('nextRetryAt: $nextRetryAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class MessageHistory extends Table
    with TableInfo<MessageHistory, MessageHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MessageHistory(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _contactNameMeta = const VerificationMeta(
    'contactName',
  );
  late final GeneratedColumn<String> contactName = GeneratedColumn<String>(
    'contact_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _senderNumberMeta = const VerificationMeta(
    'senderNumber',
  );
  late final GeneratedColumn<String> senderNumber = GeneratedColumn<String>(
    'sender_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _simSlotMeta = const VerificationMeta(
    'simSlot',
  );
  late final GeneratedColumn<String> simSlot = GeneratedColumn<String>(
    'sim_slot',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _messageBodyMeta = const VerificationMeta(
    'messageBody',
  );
  late final GeneratedColumn<String> messageBody = GeneratedColumn<String>(
    'message_body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _receivedAtMeta = const VerificationMeta(
    'receivedAt',
  );
  late final GeneratedColumn<int> receivedAt = GeneratedColumn<int>(
    'received_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _matchedRuleIdMeta = const VerificationMeta(
    'matchedRuleId',
  );
  late final GeneratedColumn<int> matchedRuleId = GeneratedColumn<int>(
    'matched_rule_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _destinationsAttemptedMeta =
      const VerificationMeta('destinationsAttempted');
  late final GeneratedColumn<String> destinationsAttempted =
      GeneratedColumn<String>(
        'destinations_attempted',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const VerificationMeta _destinationStatusMeta = const VerificationMeta(
    'destinationStatus',
  );
  late final GeneratedColumn<String> destinationStatus =
      GeneratedColumn<String>(
        'destination_status',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const VerificationMeta _destinationErrorsMeta = const VerificationMeta(
    'destinationErrors',
  );
  late final GeneratedColumn<String> destinationErrors =
      GeneratedColumn<String>(
        'destination_errors',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const VerificationMeta _retryCountMeta = const VerificationMeta(
    'retryCount',
  );
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
    'retry_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _historyStatusMeta = const VerificationMeta(
    'historyStatus',
  );
  late final GeneratedColumn<String> historyStatus = GeneratedColumn<String>(
    'history_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT \'received\'',
    defaultValue: const CustomExpression('\'received\''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    contactName,
    senderNumber,
    simSlot,
    messageBody,
    receivedAt,
    matchedRuleId,
    destinationsAttempted,
    destinationStatus,
    destinationErrors,
    retryCount,
    createdAt,
    historyStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'message_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<MessageHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('contact_name')) {
      context.handle(
        _contactNameMeta,
        contactName.isAcceptableOrUnknown(
          data['contact_name']!,
          _contactNameMeta,
        ),
      );
    }
    if (data.containsKey('sender_number')) {
      context.handle(
        _senderNumberMeta,
        senderNumber.isAcceptableOrUnknown(
          data['sender_number']!,
          _senderNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_senderNumberMeta);
    }
    if (data.containsKey('sim_slot')) {
      context.handle(
        _simSlotMeta,
        simSlot.isAcceptableOrUnknown(data['sim_slot']!, _simSlotMeta),
      );
    }
    if (data.containsKey('message_body')) {
      context.handle(
        _messageBodyMeta,
        messageBody.isAcceptableOrUnknown(
          data['message_body']!,
          _messageBodyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_messageBodyMeta);
    }
    if (data.containsKey('received_at')) {
      context.handle(
        _receivedAtMeta,
        receivedAt.isAcceptableOrUnknown(data['received_at']!, _receivedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_receivedAtMeta);
    }
    if (data.containsKey('matched_rule_id')) {
      context.handle(
        _matchedRuleIdMeta,
        matchedRuleId.isAcceptableOrUnknown(
          data['matched_rule_id']!,
          _matchedRuleIdMeta,
        ),
      );
    }
    if (data.containsKey('destinations_attempted')) {
      context.handle(
        _destinationsAttemptedMeta,
        destinationsAttempted.isAcceptableOrUnknown(
          data['destinations_attempted']!,
          _destinationsAttemptedMeta,
        ),
      );
    }
    if (data.containsKey('destination_status')) {
      context.handle(
        _destinationStatusMeta,
        destinationStatus.isAcceptableOrUnknown(
          data['destination_status']!,
          _destinationStatusMeta,
        ),
      );
    }
    if (data.containsKey('destination_errors')) {
      context.handle(
        _destinationErrorsMeta,
        destinationErrors.isAcceptableOrUnknown(
          data['destination_errors']!,
          _destinationErrorsMeta,
        ),
      );
    }
    if (data.containsKey('retry_count')) {
      context.handle(
        _retryCountMeta,
        retryCount.isAcceptableOrUnknown(data['retry_count']!, _retryCountMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('history_status')) {
      context.handle(
        _historyStatusMeta,
        historyStatus.isAcceptableOrUnknown(
          data['history_status']!,
          _historyStatusMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MessageHistoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MessageHistoryData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      contactName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_name'],
      ),
      senderNumber:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}sender_number'],
          )!,
      simSlot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sim_slot'],
      ),
      messageBody:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}message_body'],
          )!,
      receivedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}received_at'],
          )!,
      matchedRuleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}matched_rule_id'],
      ),
      destinationsAttempted: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}destinations_attempted'],
      ),
      destinationStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}destination_status'],
      ),
      destinationErrors: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}destination_errors'],
      ),
      retryCount:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}retry_count'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}created_at'],
          )!,
      historyStatus:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}history_status'],
          )!,
    );
  }

  @override
  MessageHistory createAlias(String alias) {
    return MessageHistory(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class MessageHistoryData extends DataClass
    implements Insertable<MessageHistoryData> {
  final int id;
  final String? contactName;
  final String senderNumber;
  final String? simSlot;
  final String messageBody;
  final int receivedAt;
  final int? matchedRuleId;
  final String? destinationsAttempted;
  final String? destinationStatus;
  final String? destinationErrors;
  final int retryCount;
  final int createdAt;
  final String historyStatus;
  const MessageHistoryData({
    required this.id,
    this.contactName,
    required this.senderNumber,
    this.simSlot,
    required this.messageBody,
    required this.receivedAt,
    this.matchedRuleId,
    this.destinationsAttempted,
    this.destinationStatus,
    this.destinationErrors,
    required this.retryCount,
    required this.createdAt,
    required this.historyStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || contactName != null) {
      map['contact_name'] = Variable<String>(contactName);
    }
    map['sender_number'] = Variable<String>(senderNumber);
    if (!nullToAbsent || simSlot != null) {
      map['sim_slot'] = Variable<String>(simSlot);
    }
    map['message_body'] = Variable<String>(messageBody);
    map['received_at'] = Variable<int>(receivedAt);
    if (!nullToAbsent || matchedRuleId != null) {
      map['matched_rule_id'] = Variable<int>(matchedRuleId);
    }
    if (!nullToAbsent || destinationsAttempted != null) {
      map['destinations_attempted'] = Variable<String>(destinationsAttempted);
    }
    if (!nullToAbsent || destinationStatus != null) {
      map['destination_status'] = Variable<String>(destinationStatus);
    }
    if (!nullToAbsent || destinationErrors != null) {
      map['destination_errors'] = Variable<String>(destinationErrors);
    }
    map['retry_count'] = Variable<int>(retryCount);
    map['created_at'] = Variable<int>(createdAt);
    map['history_status'] = Variable<String>(historyStatus);
    return map;
  }

  MessageHistoryCompanion toCompanion(bool nullToAbsent) {
    return MessageHistoryCompanion(
      id: Value(id),
      contactName:
          contactName == null && nullToAbsent
              ? const Value.absent()
              : Value(contactName),
      senderNumber: Value(senderNumber),
      simSlot:
          simSlot == null && nullToAbsent
              ? const Value.absent()
              : Value(simSlot),
      messageBody: Value(messageBody),
      receivedAt: Value(receivedAt),
      matchedRuleId:
          matchedRuleId == null && nullToAbsent
              ? const Value.absent()
              : Value(matchedRuleId),
      destinationsAttempted:
          destinationsAttempted == null && nullToAbsent
              ? const Value.absent()
              : Value(destinationsAttempted),
      destinationStatus:
          destinationStatus == null && nullToAbsent
              ? const Value.absent()
              : Value(destinationStatus),
      destinationErrors:
          destinationErrors == null && nullToAbsent
              ? const Value.absent()
              : Value(destinationErrors),
      retryCount: Value(retryCount),
      createdAt: Value(createdAt),
      historyStatus: Value(historyStatus),
    );
  }

  factory MessageHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MessageHistoryData(
      id: serializer.fromJson<int>(json['id']),
      contactName: serializer.fromJson<String?>(json['contact_name']),
      senderNumber: serializer.fromJson<String>(json['sender_number']),
      simSlot: serializer.fromJson<String?>(json['sim_slot']),
      messageBody: serializer.fromJson<String>(json['message_body']),
      receivedAt: serializer.fromJson<int>(json['received_at']),
      matchedRuleId: serializer.fromJson<int?>(json['matched_rule_id']),
      destinationsAttempted: serializer.fromJson<String?>(
        json['destinations_attempted'],
      ),
      destinationStatus: serializer.fromJson<String?>(
        json['destination_status'],
      ),
      destinationErrors: serializer.fromJson<String?>(
        json['destination_errors'],
      ),
      retryCount: serializer.fromJson<int>(json['retry_count']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      historyStatus: serializer.fromJson<String>(json['history_status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'contact_name': serializer.toJson<String?>(contactName),
      'sender_number': serializer.toJson<String>(senderNumber),
      'sim_slot': serializer.toJson<String?>(simSlot),
      'message_body': serializer.toJson<String>(messageBody),
      'received_at': serializer.toJson<int>(receivedAt),
      'matched_rule_id': serializer.toJson<int?>(matchedRuleId),
      'destinations_attempted': serializer.toJson<String?>(
        destinationsAttempted,
      ),
      'destination_status': serializer.toJson<String?>(destinationStatus),
      'destination_errors': serializer.toJson<String?>(destinationErrors),
      'retry_count': serializer.toJson<int>(retryCount),
      'created_at': serializer.toJson<int>(createdAt),
      'history_status': serializer.toJson<String>(historyStatus),
    };
  }

  MessageHistoryData copyWith({
    int? id,
    Value<String?> contactName = const Value.absent(),
    String? senderNumber,
    Value<String?> simSlot = const Value.absent(),
    String? messageBody,
    int? receivedAt,
    Value<int?> matchedRuleId = const Value.absent(),
    Value<String?> destinationsAttempted = const Value.absent(),
    Value<String?> destinationStatus = const Value.absent(),
    Value<String?> destinationErrors = const Value.absent(),
    int? retryCount,
    int? createdAt,
    String? historyStatus,
  }) => MessageHistoryData(
    id: id ?? this.id,
    contactName: contactName.present ? contactName.value : this.contactName,
    senderNumber: senderNumber ?? this.senderNumber,
    simSlot: simSlot.present ? simSlot.value : this.simSlot,
    messageBody: messageBody ?? this.messageBody,
    receivedAt: receivedAt ?? this.receivedAt,
    matchedRuleId:
        matchedRuleId.present ? matchedRuleId.value : this.matchedRuleId,
    destinationsAttempted:
        destinationsAttempted.present
            ? destinationsAttempted.value
            : this.destinationsAttempted,
    destinationStatus:
        destinationStatus.present
            ? destinationStatus.value
            : this.destinationStatus,
    destinationErrors:
        destinationErrors.present
            ? destinationErrors.value
            : this.destinationErrors,
    retryCount: retryCount ?? this.retryCount,
    createdAt: createdAt ?? this.createdAt,
    historyStatus: historyStatus ?? this.historyStatus,
  );
  MessageHistoryData copyWithCompanion(MessageHistoryCompanion data) {
    return MessageHistoryData(
      id: data.id.present ? data.id.value : this.id,
      contactName:
          data.contactName.present ? data.contactName.value : this.contactName,
      senderNumber:
          data.senderNumber.present
              ? data.senderNumber.value
              : this.senderNumber,
      simSlot: data.simSlot.present ? data.simSlot.value : this.simSlot,
      messageBody:
          data.messageBody.present ? data.messageBody.value : this.messageBody,
      receivedAt:
          data.receivedAt.present ? data.receivedAt.value : this.receivedAt,
      matchedRuleId:
          data.matchedRuleId.present
              ? data.matchedRuleId.value
              : this.matchedRuleId,
      destinationsAttempted:
          data.destinationsAttempted.present
              ? data.destinationsAttempted.value
              : this.destinationsAttempted,
      destinationStatus:
          data.destinationStatus.present
              ? data.destinationStatus.value
              : this.destinationStatus,
      destinationErrors:
          data.destinationErrors.present
              ? data.destinationErrors.value
              : this.destinationErrors,
      retryCount:
          data.retryCount.present ? data.retryCount.value : this.retryCount,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      historyStatus:
          data.historyStatus.present
              ? data.historyStatus.value
              : this.historyStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MessageHistoryData(')
          ..write('id: $id, ')
          ..write('contactName: $contactName, ')
          ..write('senderNumber: $senderNumber, ')
          ..write('simSlot: $simSlot, ')
          ..write('messageBody: $messageBody, ')
          ..write('receivedAt: $receivedAt, ')
          ..write('matchedRuleId: $matchedRuleId, ')
          ..write('destinationsAttempted: $destinationsAttempted, ')
          ..write('destinationStatus: $destinationStatus, ')
          ..write('destinationErrors: $destinationErrors, ')
          ..write('retryCount: $retryCount, ')
          ..write('createdAt: $createdAt, ')
          ..write('historyStatus: $historyStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    contactName,
    senderNumber,
    simSlot,
    messageBody,
    receivedAt,
    matchedRuleId,
    destinationsAttempted,
    destinationStatus,
    destinationErrors,
    retryCount,
    createdAt,
    historyStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessageHistoryData &&
          other.id == this.id &&
          other.contactName == this.contactName &&
          other.senderNumber == this.senderNumber &&
          other.simSlot == this.simSlot &&
          other.messageBody == this.messageBody &&
          other.receivedAt == this.receivedAt &&
          other.matchedRuleId == this.matchedRuleId &&
          other.destinationsAttempted == this.destinationsAttempted &&
          other.destinationStatus == this.destinationStatus &&
          other.destinationErrors == this.destinationErrors &&
          other.retryCount == this.retryCount &&
          other.createdAt == this.createdAt &&
          other.historyStatus == this.historyStatus);
}

class MessageHistoryCompanion extends UpdateCompanion<MessageHistoryData> {
  final Value<int> id;
  final Value<String?> contactName;
  final Value<String> senderNumber;
  final Value<String?> simSlot;
  final Value<String> messageBody;
  final Value<int> receivedAt;
  final Value<int?> matchedRuleId;
  final Value<String?> destinationsAttempted;
  final Value<String?> destinationStatus;
  final Value<String?> destinationErrors;
  final Value<int> retryCount;
  final Value<int> createdAt;
  final Value<String> historyStatus;
  const MessageHistoryCompanion({
    this.id = const Value.absent(),
    this.contactName = const Value.absent(),
    this.senderNumber = const Value.absent(),
    this.simSlot = const Value.absent(),
    this.messageBody = const Value.absent(),
    this.receivedAt = const Value.absent(),
    this.matchedRuleId = const Value.absent(),
    this.destinationsAttempted = const Value.absent(),
    this.destinationStatus = const Value.absent(),
    this.destinationErrors = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.historyStatus = const Value.absent(),
  });
  MessageHistoryCompanion.insert({
    this.id = const Value.absent(),
    this.contactName = const Value.absent(),
    required String senderNumber,
    this.simSlot = const Value.absent(),
    required String messageBody,
    required int receivedAt,
    this.matchedRuleId = const Value.absent(),
    this.destinationsAttempted = const Value.absent(),
    this.destinationStatus = const Value.absent(),
    this.destinationErrors = const Value.absent(),
    this.retryCount = const Value.absent(),
    required int createdAt,
    this.historyStatus = const Value.absent(),
  }) : senderNumber = Value(senderNumber),
       messageBody = Value(messageBody),
       receivedAt = Value(receivedAt),
       createdAt = Value(createdAt);
  static Insertable<MessageHistoryData> custom({
    Expression<int>? id,
    Expression<String>? contactName,
    Expression<String>? senderNumber,
    Expression<String>? simSlot,
    Expression<String>? messageBody,
    Expression<int>? receivedAt,
    Expression<int>? matchedRuleId,
    Expression<String>? destinationsAttempted,
    Expression<String>? destinationStatus,
    Expression<String>? destinationErrors,
    Expression<int>? retryCount,
    Expression<int>? createdAt,
    Expression<String>? historyStatus,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (contactName != null) 'contact_name': contactName,
      if (senderNumber != null) 'sender_number': senderNumber,
      if (simSlot != null) 'sim_slot': simSlot,
      if (messageBody != null) 'message_body': messageBody,
      if (receivedAt != null) 'received_at': receivedAt,
      if (matchedRuleId != null) 'matched_rule_id': matchedRuleId,
      if (destinationsAttempted != null)
        'destinations_attempted': destinationsAttempted,
      if (destinationStatus != null) 'destination_status': destinationStatus,
      if (destinationErrors != null) 'destination_errors': destinationErrors,
      if (retryCount != null) 'retry_count': retryCount,
      if (createdAt != null) 'created_at': createdAt,
      if (historyStatus != null) 'history_status': historyStatus,
    });
  }

  MessageHistoryCompanion copyWith({
    Value<int>? id,
    Value<String?>? contactName,
    Value<String>? senderNumber,
    Value<String?>? simSlot,
    Value<String>? messageBody,
    Value<int>? receivedAt,
    Value<int?>? matchedRuleId,
    Value<String?>? destinationsAttempted,
    Value<String?>? destinationStatus,
    Value<String?>? destinationErrors,
    Value<int>? retryCount,
    Value<int>? createdAt,
    Value<String>? historyStatus,
  }) {
    return MessageHistoryCompanion(
      id: id ?? this.id,
      contactName: contactName ?? this.contactName,
      senderNumber: senderNumber ?? this.senderNumber,
      simSlot: simSlot ?? this.simSlot,
      messageBody: messageBody ?? this.messageBody,
      receivedAt: receivedAt ?? this.receivedAt,
      matchedRuleId: matchedRuleId ?? this.matchedRuleId,
      destinationsAttempted:
          destinationsAttempted ?? this.destinationsAttempted,
      destinationStatus: destinationStatus ?? this.destinationStatus,
      destinationErrors: destinationErrors ?? this.destinationErrors,
      retryCount: retryCount ?? this.retryCount,
      createdAt: createdAt ?? this.createdAt,
      historyStatus: historyStatus ?? this.historyStatus,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (contactName.present) {
      map['contact_name'] = Variable<String>(contactName.value);
    }
    if (senderNumber.present) {
      map['sender_number'] = Variable<String>(senderNumber.value);
    }
    if (simSlot.present) {
      map['sim_slot'] = Variable<String>(simSlot.value);
    }
    if (messageBody.present) {
      map['message_body'] = Variable<String>(messageBody.value);
    }
    if (receivedAt.present) {
      map['received_at'] = Variable<int>(receivedAt.value);
    }
    if (matchedRuleId.present) {
      map['matched_rule_id'] = Variable<int>(matchedRuleId.value);
    }
    if (destinationsAttempted.present) {
      map['destinations_attempted'] = Variable<String>(
        destinationsAttempted.value,
      );
    }
    if (destinationStatus.present) {
      map['destination_status'] = Variable<String>(destinationStatus.value);
    }
    if (destinationErrors.present) {
      map['destination_errors'] = Variable<String>(destinationErrors.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (historyStatus.present) {
      map['history_status'] = Variable<String>(historyStatus.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MessageHistoryCompanion(')
          ..write('id: $id, ')
          ..write('contactName: $contactName, ')
          ..write('senderNumber: $senderNumber, ')
          ..write('simSlot: $simSlot, ')
          ..write('messageBody: $messageBody, ')
          ..write('receivedAt: $receivedAt, ')
          ..write('matchedRuleId: $matchedRuleId, ')
          ..write('destinationsAttempted: $destinationsAttempted, ')
          ..write('destinationStatus: $destinationStatus, ')
          ..write('destinationErrors: $destinationErrors, ')
          ..write('retryCount: $retryCount, ')
          ..write('createdAt: $createdAt, ')
          ..write('historyStatus: $historyStatus')
          ..write(')'))
        .toString();
  }
}

class EventLogs extends Table with TableInfo<EventLogs, EventLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  EventLogs(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _logLevelMeta = const VerificationMeta(
    'logLevel',
  );
  late final GeneratedColumn<String> logLevel = GeneratedColumn<String>(
    'log_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _logCategoryMeta = const VerificationMeta(
    'logCategory',
  );
  late final GeneratedColumn<String> logCategory = GeneratedColumn<String>(
    'log_category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _logMessageMeta = const VerificationMeta(
    'logMessage',
  );
  late final GeneratedColumn<String> logMessage = GeneratedColumn<String>(
    'log_message',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    logLevel,
    logCategory,
    logMessage,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'event_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<EventLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('log_level')) {
      context.handle(
        _logLevelMeta,
        logLevel.isAcceptableOrUnknown(data['log_level']!, _logLevelMeta),
      );
    } else if (isInserting) {
      context.missing(_logLevelMeta);
    }
    if (data.containsKey('log_category')) {
      context.handle(
        _logCategoryMeta,
        logCategory.isAcceptableOrUnknown(
          data['log_category']!,
          _logCategoryMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_logCategoryMeta);
    }
    if (data.containsKey('log_message')) {
      context.handle(
        _logMessageMeta,
        logMessage.isAcceptableOrUnknown(data['log_message']!, _logMessageMeta),
      );
    } else if (isInserting) {
      context.missing(_logMessageMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EventLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EventLog(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      logLevel:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}log_level'],
          )!,
      logCategory:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}log_category'],
          )!,
      logMessage:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}log_message'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}created_at'],
          )!,
    );
  }

  @override
  EventLogs createAlias(String alias) {
    return EventLogs(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class EventLog extends DataClass implements Insertable<EventLog> {
  final int id;
  final String logLevel;
  final String logCategory;
  final String logMessage;
  final int createdAt;
  const EventLog({
    required this.id,
    required this.logLevel,
    required this.logCategory,
    required this.logMessage,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['log_level'] = Variable<String>(logLevel);
    map['log_category'] = Variable<String>(logCategory);
    map['log_message'] = Variable<String>(logMessage);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  EventLogsCompanion toCompanion(bool nullToAbsent) {
    return EventLogsCompanion(
      id: Value(id),
      logLevel: Value(logLevel),
      logCategory: Value(logCategory),
      logMessage: Value(logMessage),
      createdAt: Value(createdAt),
    );
  }

  factory EventLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EventLog(
      id: serializer.fromJson<int>(json['id']),
      logLevel: serializer.fromJson<String>(json['log_level']),
      logCategory: serializer.fromJson<String>(json['log_category']),
      logMessage: serializer.fromJson<String>(json['log_message']),
      createdAt: serializer.fromJson<int>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'log_level': serializer.toJson<String>(logLevel),
      'log_category': serializer.toJson<String>(logCategory),
      'log_message': serializer.toJson<String>(logMessage),
      'created_at': serializer.toJson<int>(createdAt),
    };
  }

  EventLog copyWith({
    int? id,
    String? logLevel,
    String? logCategory,
    String? logMessage,
    int? createdAt,
  }) => EventLog(
    id: id ?? this.id,
    logLevel: logLevel ?? this.logLevel,
    logCategory: logCategory ?? this.logCategory,
    logMessage: logMessage ?? this.logMessage,
    createdAt: createdAt ?? this.createdAt,
  );
  EventLog copyWithCompanion(EventLogsCompanion data) {
    return EventLog(
      id: data.id.present ? data.id.value : this.id,
      logLevel: data.logLevel.present ? data.logLevel.value : this.logLevel,
      logCategory:
          data.logCategory.present ? data.logCategory.value : this.logCategory,
      logMessage:
          data.logMessage.present ? data.logMessage.value : this.logMessage,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EventLog(')
          ..write('id: $id, ')
          ..write('logLevel: $logLevel, ')
          ..write('logCategory: $logCategory, ')
          ..write('logMessage: $logMessage, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, logLevel, logCategory, logMessage, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EventLog &&
          other.id == this.id &&
          other.logLevel == this.logLevel &&
          other.logCategory == this.logCategory &&
          other.logMessage == this.logMessage &&
          other.createdAt == this.createdAt);
}

class EventLogsCompanion extends UpdateCompanion<EventLog> {
  final Value<int> id;
  final Value<String> logLevel;
  final Value<String> logCategory;
  final Value<String> logMessage;
  final Value<int> createdAt;
  const EventLogsCompanion({
    this.id = const Value.absent(),
    this.logLevel = const Value.absent(),
    this.logCategory = const Value.absent(),
    this.logMessage = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  EventLogsCompanion.insert({
    this.id = const Value.absent(),
    required String logLevel,
    required String logCategory,
    required String logMessage,
    required int createdAt,
  }) : logLevel = Value(logLevel),
       logCategory = Value(logCategory),
       logMessage = Value(logMessage),
       createdAt = Value(createdAt);
  static Insertable<EventLog> custom({
    Expression<int>? id,
    Expression<String>? logLevel,
    Expression<String>? logCategory,
    Expression<String>? logMessage,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (logLevel != null) 'log_level': logLevel,
      if (logCategory != null) 'log_category': logCategory,
      if (logMessage != null) 'log_message': logMessage,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  EventLogsCompanion copyWith({
    Value<int>? id,
    Value<String>? logLevel,
    Value<String>? logCategory,
    Value<String>? logMessage,
    Value<int>? createdAt,
  }) {
    return EventLogsCompanion(
      id: id ?? this.id,
      logLevel: logLevel ?? this.logLevel,
      logCategory: logCategory ?? this.logCategory,
      logMessage: logMessage ?? this.logMessage,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (logLevel.present) {
      map['log_level'] = Variable<String>(logLevel.value);
    }
    if (logCategory.present) {
      map['log_category'] = Variable<String>(logCategory.value);
    }
    if (logMessage.present) {
      map['log_message'] = Variable<String>(logMessage.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EventLogsCompanion(')
          ..write('id: $id, ')
          ..write('logLevel: $logLevel, ')
          ..write('logCategory: $logCategory, ')
          ..write('logMessage: $logMessage, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class CachedContacts extends Table
    with TableInfo<CachedContacts, CachedContact> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  CachedContacts(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _contactNameMeta = const VerificationMeta(
    'contactName',
  );
  late final GeneratedColumn<String> contactName = GeneratedColumn<String>(
    'contact_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _phoneNumberMeta = const VerificationMeta(
    'phoneNumber',
  );
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
    'phone_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [id, contactName, phoneNumber];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_contacts';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedContact> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('contact_name')) {
      context.handle(
        _contactNameMeta,
        contactName.isAcceptableOrUnknown(
          data['contact_name']!,
          _contactNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contactNameMeta);
    }
    if (data.containsKey('phone_number')) {
      context.handle(
        _phoneNumberMeta,
        phoneNumber.isAcceptableOrUnknown(
          data['phone_number']!,
          _phoneNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_phoneNumberMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedContact map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedContact(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      contactName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}contact_name'],
          )!,
      phoneNumber:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}phone_number'],
          )!,
    );
  }

  @override
  CachedContacts createAlias(String alias) {
    return CachedContacts(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class CachedContact extends DataClass implements Insertable<CachedContact> {
  final int id;
  final String contactName;
  final String phoneNumber;
  const CachedContact({
    required this.id,
    required this.contactName,
    required this.phoneNumber,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['contact_name'] = Variable<String>(contactName);
    map['phone_number'] = Variable<String>(phoneNumber);
    return map;
  }

  CachedContactsCompanion toCompanion(bool nullToAbsent) {
    return CachedContactsCompanion(
      id: Value(id),
      contactName: Value(contactName),
      phoneNumber: Value(phoneNumber),
    );
  }

  factory CachedContact.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedContact(
      id: serializer.fromJson<int>(json['id']),
      contactName: serializer.fromJson<String>(json['contact_name']),
      phoneNumber: serializer.fromJson<String>(json['phone_number']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'contact_name': serializer.toJson<String>(contactName),
      'phone_number': serializer.toJson<String>(phoneNumber),
    };
  }

  CachedContact copyWith({int? id, String? contactName, String? phoneNumber}) =>
      CachedContact(
        id: id ?? this.id,
        contactName: contactName ?? this.contactName,
        phoneNumber: phoneNumber ?? this.phoneNumber,
      );
  CachedContact copyWithCompanion(CachedContactsCompanion data) {
    return CachedContact(
      id: data.id.present ? data.id.value : this.id,
      contactName:
          data.contactName.present ? data.contactName.value : this.contactName,
      phoneNumber:
          data.phoneNumber.present ? data.phoneNumber.value : this.phoneNumber,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedContact(')
          ..write('id: $id, ')
          ..write('contactName: $contactName, ')
          ..write('phoneNumber: $phoneNumber')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, contactName, phoneNumber);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedContact &&
          other.id == this.id &&
          other.contactName == this.contactName &&
          other.phoneNumber == this.phoneNumber);
}

class CachedContactsCompanion extends UpdateCompanion<CachedContact> {
  final Value<int> id;
  final Value<String> contactName;
  final Value<String> phoneNumber;
  const CachedContactsCompanion({
    this.id = const Value.absent(),
    this.contactName = const Value.absent(),
    this.phoneNumber = const Value.absent(),
  });
  CachedContactsCompanion.insert({
    this.id = const Value.absent(),
    required String contactName,
    required String phoneNumber,
  }) : contactName = Value(contactName),
       phoneNumber = Value(phoneNumber);
  static Insertable<CachedContact> custom({
    Expression<int>? id,
    Expression<String>? contactName,
    Expression<String>? phoneNumber,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (contactName != null) 'contact_name': contactName,
      if (phoneNumber != null) 'phone_number': phoneNumber,
    });
  }

  CachedContactsCompanion copyWith({
    Value<int>? id,
    Value<String>? contactName,
    Value<String>? phoneNumber,
  }) {
    return CachedContactsCompanion(
      id: id ?? this.id,
      contactName: contactName ?? this.contactName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (contactName.present) {
      map['contact_name'] = Variable<String>(contactName.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedContactsCompanion(')
          ..write('id: $id, ')
          ..write('contactName: $contactName, ')
          ..write('phoneNumber: $phoneNumber')
          ..write(')'))
        .toString();
  }
}

class MessageTemplates extends Table
    with TableInfo<MessageTemplates, MessageTemplate> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MessageTemplates(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _templateNameMeta = const VerificationMeta(
    'templateName',
  );
  late final GeneratedColumn<String> templateName = GeneratedColumn<String>(
    'template_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _templateBodyMeta = const VerificationMeta(
    'templateBody',
  );
  late final GeneratedColumn<String> templateBody = GeneratedColumn<String>(
    'template_body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _isDefaultMeta = const VerificationMeta(
    'isDefault',
  );
  late final GeneratedColumn<int> isDefault = GeneratedColumn<int>(
    'is_default',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0',
    defaultValue: const CustomExpression('0'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    templateName,
    templateBody,
    isDefault,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'message_templates';
  @override
  VerificationContext validateIntegrity(
    Insertable<MessageTemplate> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('template_name')) {
      context.handle(
        _templateNameMeta,
        templateName.isAcceptableOrUnknown(
          data['template_name']!,
          _templateNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_templateNameMeta);
    }
    if (data.containsKey('template_body')) {
      context.handle(
        _templateBodyMeta,
        templateBody.isAcceptableOrUnknown(
          data['template_body']!,
          _templateBodyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_templateBodyMeta);
    }
    if (data.containsKey('is_default')) {
      context.handle(
        _isDefaultMeta,
        isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MessageTemplate map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MessageTemplate(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      templateName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}template_name'],
          )!,
      templateBody:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}template_body'],
          )!,
      isDefault:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}is_default'],
          )!,
    );
  }

  @override
  MessageTemplates createAlias(String alias) {
    return MessageTemplates(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class MessageTemplate extends DataClass implements Insertable<MessageTemplate> {
  final int id;
  final String templateName;
  final String templateBody;
  final int isDefault;
  const MessageTemplate({
    required this.id,
    required this.templateName,
    required this.templateBody,
    required this.isDefault,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['template_name'] = Variable<String>(templateName);
    map['template_body'] = Variable<String>(templateBody);
    map['is_default'] = Variable<int>(isDefault);
    return map;
  }

  MessageTemplatesCompanion toCompanion(bool nullToAbsent) {
    return MessageTemplatesCompanion(
      id: Value(id),
      templateName: Value(templateName),
      templateBody: Value(templateBody),
      isDefault: Value(isDefault),
    );
  }

  factory MessageTemplate.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MessageTemplate(
      id: serializer.fromJson<int>(json['id']),
      templateName: serializer.fromJson<String>(json['template_name']),
      templateBody: serializer.fromJson<String>(json['template_body']),
      isDefault: serializer.fromJson<int>(json['is_default']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'template_name': serializer.toJson<String>(templateName),
      'template_body': serializer.toJson<String>(templateBody),
      'is_default': serializer.toJson<int>(isDefault),
    };
  }

  MessageTemplate copyWith({
    int? id,
    String? templateName,
    String? templateBody,
    int? isDefault,
  }) => MessageTemplate(
    id: id ?? this.id,
    templateName: templateName ?? this.templateName,
    templateBody: templateBody ?? this.templateBody,
    isDefault: isDefault ?? this.isDefault,
  );
  MessageTemplate copyWithCompanion(MessageTemplatesCompanion data) {
    return MessageTemplate(
      id: data.id.present ? data.id.value : this.id,
      templateName:
          data.templateName.present
              ? data.templateName.value
              : this.templateName,
      templateBody:
          data.templateBody.present
              ? data.templateBody.value
              : this.templateBody,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MessageTemplate(')
          ..write('id: $id, ')
          ..write('templateName: $templateName, ')
          ..write('templateBody: $templateBody, ')
          ..write('isDefault: $isDefault')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, templateName, templateBody, isDefault);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessageTemplate &&
          other.id == this.id &&
          other.templateName == this.templateName &&
          other.templateBody == this.templateBody &&
          other.isDefault == this.isDefault);
}

class MessageTemplatesCompanion extends UpdateCompanion<MessageTemplate> {
  final Value<int> id;
  final Value<String> templateName;
  final Value<String> templateBody;
  final Value<int> isDefault;
  const MessageTemplatesCompanion({
    this.id = const Value.absent(),
    this.templateName = const Value.absent(),
    this.templateBody = const Value.absent(),
    this.isDefault = const Value.absent(),
  });
  MessageTemplatesCompanion.insert({
    this.id = const Value.absent(),
    required String templateName,
    required String templateBody,
    this.isDefault = const Value.absent(),
  }) : templateName = Value(templateName),
       templateBody = Value(templateBody);
  static Insertable<MessageTemplate> custom({
    Expression<int>? id,
    Expression<String>? templateName,
    Expression<String>? templateBody,
    Expression<int>? isDefault,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (templateName != null) 'template_name': templateName,
      if (templateBody != null) 'template_body': templateBody,
      if (isDefault != null) 'is_default': isDefault,
    });
  }

  MessageTemplatesCompanion copyWith({
    Value<int>? id,
    Value<String>? templateName,
    Value<String>? templateBody,
    Value<int>? isDefault,
  }) {
    return MessageTemplatesCompanion(
      id: id ?? this.id,
      templateName: templateName ?? this.templateName,
      templateBody: templateBody ?? this.templateBody,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (templateName.present) {
      map['template_name'] = Variable<String>(templateName.value);
    }
    if (templateBody.present) {
      map['template_body'] = Variable<String>(templateBody.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<int>(isDefault.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MessageTemplatesCompanion(')
          ..write('id: $id, ')
          ..write('templateName: $templateName, ')
          ..write('templateBody: $templateBody, ')
          ..write('isDefault: $isDefault')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final Settings settings = Settings(this);
  late final Rules rules = Rules(this);
  late final ForwardQueue forwardQueue = ForwardQueue(this);
  late final MessageHistory messageHistory = MessageHistory(this);
  late final EventLogs eventLogs = EventLogs(this);
  late final CachedContacts cachedContacts = CachedContacts(this);
  late final MessageTemplates messageTemplates = MessageTemplates(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    settings,
    rules,
    forwardQueue,
    messageHistory,
    eventLogs,
    cachedContacts,
    messageTemplates,
  ];
}

typedef $SettingsCreateCompanionBuilder =
    SettingsCompanion Function({
      required String settingKey,
      required String value,
      required String type,
      Value<int> rowid,
    });
typedef $SettingsUpdateCompanionBuilder =
    SettingsCompanion Function({
      Value<String> settingKey,
      Value<String> value,
      Value<String> type,
      Value<int> rowid,
    });

class $SettingsFilterComposer extends Composer<_$AppDatabase, Settings> {
  $SettingsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );
}

class $SettingsOrderingComposer extends Composer<_$AppDatabase, Settings> {
  $SettingsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );
}

class $SettingsAnnotationComposer extends Composer<_$AppDatabase, Settings> {
  $SettingsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);
}

class $SettingsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Settings,
          Setting,
          $SettingsFilterComposer,
          $SettingsOrderingComposer,
          $SettingsAnnotationComposer,
          $SettingsCreateCompanionBuilder,
          $SettingsUpdateCompanionBuilder,
          (Setting, BaseReferences<_$AppDatabase, Settings, Setting>),
          Setting,
          PrefetchHooks Function()
        > {
  $SettingsTableManager(_$AppDatabase db, Settings table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $SettingsFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $SettingsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $SettingsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> settingKey = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SettingsCompanion(
                settingKey: settingKey,
                value: value,
                type: type,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String settingKey,
                required String value,
                required String type,
                Value<int> rowid = const Value.absent(),
              }) => SettingsCompanion.insert(
                settingKey: settingKey,
                value: value,
                type: type,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $SettingsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Settings,
      Setting,
      $SettingsFilterComposer,
      $SettingsOrderingComposer,
      $SettingsAnnotationComposer,
      $SettingsCreateCompanionBuilder,
      $SettingsUpdateCompanionBuilder,
      (Setting, BaseReferences<_$AppDatabase, Settings, Setting>),
      Setting,
      PrefetchHooks Function()
    >;
typedef $RulesCreateCompanionBuilder =
    RulesCompanion Function({
      Value<int> id,
      Value<int> isEnabled,
      Value<int> priority,
      required String ruleName,
      required String mode,
      Value<String?> keywords,
      Value<String?> regexPattern,
      Value<String?> contactList,
      Value<String?> allowedSim,
      Value<String?> timeStart,
      Value<String?> timeEnd,
      Value<String?> weekdays,
      Value<String?> otpDigitLengths,
      Value<int?> selectedTemplateId,
      Value<int> destinationMethods,
      required int createdAt,
      required int updatedAt,
    });
typedef $RulesUpdateCompanionBuilder =
    RulesCompanion Function({
      Value<int> id,
      Value<int> isEnabled,
      Value<int> priority,
      Value<String> ruleName,
      Value<String> mode,
      Value<String?> keywords,
      Value<String?> regexPattern,
      Value<String?> contactList,
      Value<String?> allowedSim,
      Value<String?> timeStart,
      Value<String?> timeEnd,
      Value<String?> weekdays,
      Value<String?> otpDigitLengths,
      Value<int?> selectedTemplateId,
      Value<int> destinationMethods,
      Value<int> createdAt,
      Value<int> updatedAt,
    });

class $RulesFilterComposer extends Composer<_$AppDatabase, Rules> {
  $RulesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ruleName => $composableBuilder(
    column: $table.ruleName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keywords => $composableBuilder(
    column: $table.keywords,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get regexPattern => $composableBuilder(
    column: $table.regexPattern,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactList => $composableBuilder(
    column: $table.contactList,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allowedSim => $composableBuilder(
    column: $table.allowedSim,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timeStart => $composableBuilder(
    column: $table.timeStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timeEnd => $composableBuilder(
    column: $table.timeEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weekdays => $composableBuilder(
    column: $table.weekdays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get otpDigitLengths => $composableBuilder(
    column: $table.otpDigitLengths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get selectedTemplateId => $composableBuilder(
    column: $table.selectedTemplateId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get destinationMethods => $composableBuilder(
    column: $table.destinationMethods,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $RulesOrderingComposer extends Composer<_$AppDatabase, Rules> {
  $RulesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ruleName => $composableBuilder(
    column: $table.ruleName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keywords => $composableBuilder(
    column: $table.keywords,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get regexPattern => $composableBuilder(
    column: $table.regexPattern,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactList => $composableBuilder(
    column: $table.contactList,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allowedSim => $composableBuilder(
    column: $table.allowedSim,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timeStart => $composableBuilder(
    column: $table.timeStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timeEnd => $composableBuilder(
    column: $table.timeEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weekdays => $composableBuilder(
    column: $table.weekdays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get otpDigitLengths => $composableBuilder(
    column: $table.otpDigitLengths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get selectedTemplateId => $composableBuilder(
    column: $table.selectedTemplateId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get destinationMethods => $composableBuilder(
    column: $table.destinationMethods,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $RulesAnnotationComposer extends Composer<_$AppDatabase, Rules> {
  $RulesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  GeneratedColumn<int> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<String> get ruleName =>
      $composableBuilder(column: $table.ruleName, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<String> get keywords =>
      $composableBuilder(column: $table.keywords, builder: (column) => column);

  GeneratedColumn<String> get regexPattern => $composableBuilder(
    column: $table.regexPattern,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contactList => $composableBuilder(
    column: $table.contactList,
    builder: (column) => column,
  );

  GeneratedColumn<String> get allowedSim => $composableBuilder(
    column: $table.allowedSim,
    builder: (column) => column,
  );

  GeneratedColumn<String> get timeStart =>
      $composableBuilder(column: $table.timeStart, builder: (column) => column);

  GeneratedColumn<String> get timeEnd =>
      $composableBuilder(column: $table.timeEnd, builder: (column) => column);

  GeneratedColumn<String> get weekdays =>
      $composableBuilder(column: $table.weekdays, builder: (column) => column);

  GeneratedColumn<String> get otpDigitLengths => $composableBuilder(
    column: $table.otpDigitLengths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get selectedTemplateId => $composableBuilder(
    column: $table.selectedTemplateId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get destinationMethods => $composableBuilder(
    column: $table.destinationMethods,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $RulesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Rules,
          Rule,
          $RulesFilterComposer,
          $RulesOrderingComposer,
          $RulesAnnotationComposer,
          $RulesCreateCompanionBuilder,
          $RulesUpdateCompanionBuilder,
          (Rule, BaseReferences<_$AppDatabase, Rules, Rule>),
          Rule,
          PrefetchHooks Function()
        > {
  $RulesTableManager(_$AppDatabase db, Rules table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $RulesFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $RulesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $RulesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> isEnabled = const Value.absent(),
                Value<int> priority = const Value.absent(),
                Value<String> ruleName = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<String?> keywords = const Value.absent(),
                Value<String?> regexPattern = const Value.absent(),
                Value<String?> contactList = const Value.absent(),
                Value<String?> allowedSim = const Value.absent(),
                Value<String?> timeStart = const Value.absent(),
                Value<String?> timeEnd = const Value.absent(),
                Value<String?> weekdays = const Value.absent(),
                Value<String?> otpDigitLengths = const Value.absent(),
                Value<int?> selectedTemplateId = const Value.absent(),
                Value<int> destinationMethods = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => RulesCompanion(
                id: id,
                isEnabled: isEnabled,
                priority: priority,
                ruleName: ruleName,
                mode: mode,
                keywords: keywords,
                regexPattern: regexPattern,
                contactList: contactList,
                allowedSim: allowedSim,
                timeStart: timeStart,
                timeEnd: timeEnd,
                weekdays: weekdays,
                otpDigitLengths: otpDigitLengths,
                selectedTemplateId: selectedTemplateId,
                destinationMethods: destinationMethods,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> isEnabled = const Value.absent(),
                Value<int> priority = const Value.absent(),
                required String ruleName,
                required String mode,
                Value<String?> keywords = const Value.absent(),
                Value<String?> regexPattern = const Value.absent(),
                Value<String?> contactList = const Value.absent(),
                Value<String?> allowedSim = const Value.absent(),
                Value<String?> timeStart = const Value.absent(),
                Value<String?> timeEnd = const Value.absent(),
                Value<String?> weekdays = const Value.absent(),
                Value<String?> otpDigitLengths = const Value.absent(),
                Value<int?> selectedTemplateId = const Value.absent(),
                Value<int> destinationMethods = const Value.absent(),
                required int createdAt,
                required int updatedAt,
              }) => RulesCompanion.insert(
                id: id,
                isEnabled: isEnabled,
                priority: priority,
                ruleName: ruleName,
                mode: mode,
                keywords: keywords,
                regexPattern: regexPattern,
                contactList: contactList,
                allowedSim: allowedSim,
                timeStart: timeStart,
                timeEnd: timeEnd,
                weekdays: weekdays,
                otpDigitLengths: otpDigitLengths,
                selectedTemplateId: selectedTemplateId,
                destinationMethods: destinationMethods,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $RulesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Rules,
      Rule,
      $RulesFilterComposer,
      $RulesOrderingComposer,
      $RulesAnnotationComposer,
      $RulesCreateCompanionBuilder,
      $RulesUpdateCompanionBuilder,
      (Rule, BaseReferences<_$AppDatabase, Rules, Rule>),
      Rule,
      PrefetchHooks Function()
    >;
typedef $ForwardQueueCreateCompanionBuilder =
    ForwardQueueCompanion Function({
      Value<int> id,
      required int smsReference,
      required String destinationMethod,
      required String payloadData,
      required String queueStatus,
      Value<int> retryCount,
      Value<int?> nextRetryAt,
      required int createdAt,
    });
typedef $ForwardQueueUpdateCompanionBuilder =
    ForwardQueueCompanion Function({
      Value<int> id,
      Value<int> smsReference,
      Value<String> destinationMethod,
      Value<String> payloadData,
      Value<String> queueStatus,
      Value<int> retryCount,
      Value<int?> nextRetryAt,
      Value<int> createdAt,
    });

class $ForwardQueueFilterComposer
    extends Composer<_$AppDatabase, ForwardQueue> {
  $ForwardQueueFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get smsReference => $composableBuilder(
    column: $table.smsReference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destinationMethod => $composableBuilder(
    column: $table.destinationMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadData => $composableBuilder(
    column: $table.payloadData,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get queueStatus => $composableBuilder(
    column: $table.queueStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $ForwardQueueOrderingComposer
    extends Composer<_$AppDatabase, ForwardQueue> {
  $ForwardQueueOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get smsReference => $composableBuilder(
    column: $table.smsReference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destinationMethod => $composableBuilder(
    column: $table.destinationMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadData => $composableBuilder(
    column: $table.payloadData,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get queueStatus => $composableBuilder(
    column: $table.queueStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $ForwardQueueAnnotationComposer
    extends Composer<_$AppDatabase, ForwardQueue> {
  $ForwardQueueAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get smsReference => $composableBuilder(
    column: $table.smsReference,
    builder: (column) => column,
  );

  GeneratedColumn<String> get destinationMethod => $composableBuilder(
    column: $table.destinationMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payloadData => $composableBuilder(
    column: $table.payloadData,
    builder: (column) => column,
  );

  GeneratedColumn<String> get queueStatus => $composableBuilder(
    column: $table.queueStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $ForwardQueueTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          ForwardQueue,
          ForwardQueueData,
          $ForwardQueueFilterComposer,
          $ForwardQueueOrderingComposer,
          $ForwardQueueAnnotationComposer,
          $ForwardQueueCreateCompanionBuilder,
          $ForwardQueueUpdateCompanionBuilder,
          (
            ForwardQueueData,
            BaseReferences<_$AppDatabase, ForwardQueue, ForwardQueueData>,
          ),
          ForwardQueueData,
          PrefetchHooks Function()
        > {
  $ForwardQueueTableManager(_$AppDatabase db, ForwardQueue table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $ForwardQueueFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $ForwardQueueOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $ForwardQueueAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> smsReference = const Value.absent(),
                Value<String> destinationMethod = const Value.absent(),
                Value<String> payloadData = const Value.absent(),
                Value<String> queueStatus = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<int?> nextRetryAt = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => ForwardQueueCompanion(
                id: id,
                smsReference: smsReference,
                destinationMethod: destinationMethod,
                payloadData: payloadData,
                queueStatus: queueStatus,
                retryCount: retryCount,
                nextRetryAt: nextRetryAt,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int smsReference,
                required String destinationMethod,
                required String payloadData,
                required String queueStatus,
                Value<int> retryCount = const Value.absent(),
                Value<int?> nextRetryAt = const Value.absent(),
                required int createdAt,
              }) => ForwardQueueCompanion.insert(
                id: id,
                smsReference: smsReference,
                destinationMethod: destinationMethod,
                payloadData: payloadData,
                queueStatus: queueStatus,
                retryCount: retryCount,
                nextRetryAt: nextRetryAt,
                createdAt: createdAt,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $ForwardQueueProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      ForwardQueue,
      ForwardQueueData,
      $ForwardQueueFilterComposer,
      $ForwardQueueOrderingComposer,
      $ForwardQueueAnnotationComposer,
      $ForwardQueueCreateCompanionBuilder,
      $ForwardQueueUpdateCompanionBuilder,
      (
        ForwardQueueData,
        BaseReferences<_$AppDatabase, ForwardQueue, ForwardQueueData>,
      ),
      ForwardQueueData,
      PrefetchHooks Function()
    >;
typedef $MessageHistoryCreateCompanionBuilder =
    MessageHistoryCompanion Function({
      Value<int> id,
      Value<String?> contactName,
      required String senderNumber,
      Value<String?> simSlot,
      required String messageBody,
      required int receivedAt,
      Value<int?> matchedRuleId,
      Value<String?> destinationsAttempted,
      Value<String?> destinationStatus,
      Value<String?> destinationErrors,
      Value<int> retryCount,
      required int createdAt,
      Value<String> historyStatus,
    });
typedef $MessageHistoryUpdateCompanionBuilder =
    MessageHistoryCompanion Function({
      Value<int> id,
      Value<String?> contactName,
      Value<String> senderNumber,
      Value<String?> simSlot,
      Value<String> messageBody,
      Value<int> receivedAt,
      Value<int?> matchedRuleId,
      Value<String?> destinationsAttempted,
      Value<String?> destinationStatus,
      Value<String?> destinationErrors,
      Value<int> retryCount,
      Value<int> createdAt,
      Value<String> historyStatus,
    });

class $MessageHistoryFilterComposer
    extends Composer<_$AppDatabase, MessageHistory> {
  $MessageHistoryFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactName => $composableBuilder(
    column: $table.contactName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get senderNumber => $composableBuilder(
    column: $table.senderNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get simSlot => $composableBuilder(
    column: $table.simSlot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get messageBody => $composableBuilder(
    column: $table.messageBody,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get receivedAt => $composableBuilder(
    column: $table.receivedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get matchedRuleId => $composableBuilder(
    column: $table.matchedRuleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destinationsAttempted => $composableBuilder(
    column: $table.destinationsAttempted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destinationStatus => $composableBuilder(
    column: $table.destinationStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destinationErrors => $composableBuilder(
    column: $table.destinationErrors,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get historyStatus => $composableBuilder(
    column: $table.historyStatus,
    builder: (column) => ColumnFilters(column),
  );
}

class $MessageHistoryOrderingComposer
    extends Composer<_$AppDatabase, MessageHistory> {
  $MessageHistoryOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactName => $composableBuilder(
    column: $table.contactName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get senderNumber => $composableBuilder(
    column: $table.senderNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get simSlot => $composableBuilder(
    column: $table.simSlot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get messageBody => $composableBuilder(
    column: $table.messageBody,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get receivedAt => $composableBuilder(
    column: $table.receivedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get matchedRuleId => $composableBuilder(
    column: $table.matchedRuleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destinationsAttempted => $composableBuilder(
    column: $table.destinationsAttempted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destinationStatus => $composableBuilder(
    column: $table.destinationStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destinationErrors => $composableBuilder(
    column: $table.destinationErrors,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get historyStatus => $composableBuilder(
    column: $table.historyStatus,
    builder: (column) => ColumnOrderings(column),
  );
}

class $MessageHistoryAnnotationComposer
    extends Composer<_$AppDatabase, MessageHistory> {
  $MessageHistoryAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contactName => $composableBuilder(
    column: $table.contactName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get senderNumber => $composableBuilder(
    column: $table.senderNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get simSlot =>
      $composableBuilder(column: $table.simSlot, builder: (column) => column);

  GeneratedColumn<String> get messageBody => $composableBuilder(
    column: $table.messageBody,
    builder: (column) => column,
  );

  GeneratedColumn<int> get receivedAt => $composableBuilder(
    column: $table.receivedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get matchedRuleId => $composableBuilder(
    column: $table.matchedRuleId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get destinationsAttempted => $composableBuilder(
    column: $table.destinationsAttempted,
    builder: (column) => column,
  );

  GeneratedColumn<String> get destinationStatus => $composableBuilder(
    column: $table.destinationStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get destinationErrors => $composableBuilder(
    column: $table.destinationErrors,
    builder: (column) => column,
  );

  GeneratedColumn<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get historyStatus => $composableBuilder(
    column: $table.historyStatus,
    builder: (column) => column,
  );
}

class $MessageHistoryTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          MessageHistory,
          MessageHistoryData,
          $MessageHistoryFilterComposer,
          $MessageHistoryOrderingComposer,
          $MessageHistoryAnnotationComposer,
          $MessageHistoryCreateCompanionBuilder,
          $MessageHistoryUpdateCompanionBuilder,
          (
            MessageHistoryData,
            BaseReferences<_$AppDatabase, MessageHistory, MessageHistoryData>,
          ),
          MessageHistoryData,
          PrefetchHooks Function()
        > {
  $MessageHistoryTableManager(_$AppDatabase db, MessageHistory table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $MessageHistoryFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $MessageHistoryOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $MessageHistoryAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> contactName = const Value.absent(),
                Value<String> senderNumber = const Value.absent(),
                Value<String?> simSlot = const Value.absent(),
                Value<String> messageBody = const Value.absent(),
                Value<int> receivedAt = const Value.absent(),
                Value<int?> matchedRuleId = const Value.absent(),
                Value<String?> destinationsAttempted = const Value.absent(),
                Value<String?> destinationStatus = const Value.absent(),
                Value<String?> destinationErrors = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<String> historyStatus = const Value.absent(),
              }) => MessageHistoryCompanion(
                id: id,
                contactName: contactName,
                senderNumber: senderNumber,
                simSlot: simSlot,
                messageBody: messageBody,
                receivedAt: receivedAt,
                matchedRuleId: matchedRuleId,
                destinationsAttempted: destinationsAttempted,
                destinationStatus: destinationStatus,
                destinationErrors: destinationErrors,
                retryCount: retryCount,
                createdAt: createdAt,
                historyStatus: historyStatus,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> contactName = const Value.absent(),
                required String senderNumber,
                Value<String?> simSlot = const Value.absent(),
                required String messageBody,
                required int receivedAt,
                Value<int?> matchedRuleId = const Value.absent(),
                Value<String?> destinationsAttempted = const Value.absent(),
                Value<String?> destinationStatus = const Value.absent(),
                Value<String?> destinationErrors = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                required int createdAt,
                Value<String> historyStatus = const Value.absent(),
              }) => MessageHistoryCompanion.insert(
                id: id,
                contactName: contactName,
                senderNumber: senderNumber,
                simSlot: simSlot,
                messageBody: messageBody,
                receivedAt: receivedAt,
                matchedRuleId: matchedRuleId,
                destinationsAttempted: destinationsAttempted,
                destinationStatus: destinationStatus,
                destinationErrors: destinationErrors,
                retryCount: retryCount,
                createdAt: createdAt,
                historyStatus: historyStatus,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $MessageHistoryProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      MessageHistory,
      MessageHistoryData,
      $MessageHistoryFilterComposer,
      $MessageHistoryOrderingComposer,
      $MessageHistoryAnnotationComposer,
      $MessageHistoryCreateCompanionBuilder,
      $MessageHistoryUpdateCompanionBuilder,
      (
        MessageHistoryData,
        BaseReferences<_$AppDatabase, MessageHistory, MessageHistoryData>,
      ),
      MessageHistoryData,
      PrefetchHooks Function()
    >;
typedef $EventLogsCreateCompanionBuilder =
    EventLogsCompanion Function({
      Value<int> id,
      required String logLevel,
      required String logCategory,
      required String logMessage,
      required int createdAt,
    });
typedef $EventLogsUpdateCompanionBuilder =
    EventLogsCompanion Function({
      Value<int> id,
      Value<String> logLevel,
      Value<String> logCategory,
      Value<String> logMessage,
      Value<int> createdAt,
    });

class $EventLogsFilterComposer extends Composer<_$AppDatabase, EventLogs> {
  $EventLogsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logLevel => $composableBuilder(
    column: $table.logLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logCategory => $composableBuilder(
    column: $table.logCategory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logMessage => $composableBuilder(
    column: $table.logMessage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $EventLogsOrderingComposer extends Composer<_$AppDatabase, EventLogs> {
  $EventLogsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logLevel => $composableBuilder(
    column: $table.logLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logCategory => $composableBuilder(
    column: $table.logCategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logMessage => $composableBuilder(
    column: $table.logMessage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $EventLogsAnnotationComposer extends Composer<_$AppDatabase, EventLogs> {
  $EventLogsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get logLevel =>
      $composableBuilder(column: $table.logLevel, builder: (column) => column);

  GeneratedColumn<String> get logCategory => $composableBuilder(
    column: $table.logCategory,
    builder: (column) => column,
  );

  GeneratedColumn<String> get logMessage => $composableBuilder(
    column: $table.logMessage,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $EventLogsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          EventLogs,
          EventLog,
          $EventLogsFilterComposer,
          $EventLogsOrderingComposer,
          $EventLogsAnnotationComposer,
          $EventLogsCreateCompanionBuilder,
          $EventLogsUpdateCompanionBuilder,
          (EventLog, BaseReferences<_$AppDatabase, EventLogs, EventLog>),
          EventLog,
          PrefetchHooks Function()
        > {
  $EventLogsTableManager(_$AppDatabase db, EventLogs table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $EventLogsFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $EventLogsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $EventLogsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> logLevel = const Value.absent(),
                Value<String> logCategory = const Value.absent(),
                Value<String> logMessage = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => EventLogsCompanion(
                id: id,
                logLevel: logLevel,
                logCategory: logCategory,
                logMessage: logMessage,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String logLevel,
                required String logCategory,
                required String logMessage,
                required int createdAt,
              }) => EventLogsCompanion.insert(
                id: id,
                logLevel: logLevel,
                logCategory: logCategory,
                logMessage: logMessage,
                createdAt: createdAt,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $EventLogsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      EventLogs,
      EventLog,
      $EventLogsFilterComposer,
      $EventLogsOrderingComposer,
      $EventLogsAnnotationComposer,
      $EventLogsCreateCompanionBuilder,
      $EventLogsUpdateCompanionBuilder,
      (EventLog, BaseReferences<_$AppDatabase, EventLogs, EventLog>),
      EventLog,
      PrefetchHooks Function()
    >;
typedef $CachedContactsCreateCompanionBuilder =
    CachedContactsCompanion Function({
      Value<int> id,
      required String contactName,
      required String phoneNumber,
    });
typedef $CachedContactsUpdateCompanionBuilder =
    CachedContactsCompanion Function({
      Value<int> id,
      Value<String> contactName,
      Value<String> phoneNumber,
    });

class $CachedContactsFilterComposer
    extends Composer<_$AppDatabase, CachedContacts> {
  $CachedContactsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactName => $composableBuilder(
    column: $table.contactName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnFilters(column),
  );
}

class $CachedContactsOrderingComposer
    extends Composer<_$AppDatabase, CachedContacts> {
  $CachedContactsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactName => $composableBuilder(
    column: $table.contactName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnOrderings(column),
  );
}

class $CachedContactsAnnotationComposer
    extends Composer<_$AppDatabase, CachedContacts> {
  $CachedContactsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contactName => $composableBuilder(
    column: $table.contactName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => column,
  );
}

class $CachedContactsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          CachedContacts,
          CachedContact,
          $CachedContactsFilterComposer,
          $CachedContactsOrderingComposer,
          $CachedContactsAnnotationComposer,
          $CachedContactsCreateCompanionBuilder,
          $CachedContactsUpdateCompanionBuilder,
          (
            CachedContact,
            BaseReferences<_$AppDatabase, CachedContacts, CachedContact>,
          ),
          CachedContact,
          PrefetchHooks Function()
        > {
  $CachedContactsTableManager(_$AppDatabase db, CachedContacts table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $CachedContactsFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $CachedContactsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $CachedContactsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> contactName = const Value.absent(),
                Value<String> phoneNumber = const Value.absent(),
              }) => CachedContactsCompanion(
                id: id,
                contactName: contactName,
                phoneNumber: phoneNumber,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String contactName,
                required String phoneNumber,
              }) => CachedContactsCompanion.insert(
                id: id,
                contactName: contactName,
                phoneNumber: phoneNumber,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $CachedContactsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      CachedContacts,
      CachedContact,
      $CachedContactsFilterComposer,
      $CachedContactsOrderingComposer,
      $CachedContactsAnnotationComposer,
      $CachedContactsCreateCompanionBuilder,
      $CachedContactsUpdateCompanionBuilder,
      (
        CachedContact,
        BaseReferences<_$AppDatabase, CachedContacts, CachedContact>,
      ),
      CachedContact,
      PrefetchHooks Function()
    >;
typedef $MessageTemplatesCreateCompanionBuilder =
    MessageTemplatesCompanion Function({
      Value<int> id,
      required String templateName,
      required String templateBody,
      Value<int> isDefault,
    });
typedef $MessageTemplatesUpdateCompanionBuilder =
    MessageTemplatesCompanion Function({
      Value<int> id,
      Value<String> templateName,
      Value<String> templateBody,
      Value<int> isDefault,
    });

class $MessageTemplatesFilterComposer
    extends Composer<_$AppDatabase, MessageTemplates> {
  $MessageTemplatesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get templateName => $composableBuilder(
    column: $table.templateName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get templateBody => $composableBuilder(
    column: $table.templateBody,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnFilters(column),
  );
}

class $MessageTemplatesOrderingComposer
    extends Composer<_$AppDatabase, MessageTemplates> {
  $MessageTemplatesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get templateName => $composableBuilder(
    column: $table.templateName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get templateBody => $composableBuilder(
    column: $table.templateBody,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnOrderings(column),
  );
}

class $MessageTemplatesAnnotationComposer
    extends Composer<_$AppDatabase, MessageTemplates> {
  $MessageTemplatesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get templateName => $composableBuilder(
    column: $table.templateName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get templateBody => $composableBuilder(
    column: $table.templateBody,
    builder: (column) => column,
  );

  GeneratedColumn<int> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);
}

class $MessageTemplatesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          MessageTemplates,
          MessageTemplate,
          $MessageTemplatesFilterComposer,
          $MessageTemplatesOrderingComposer,
          $MessageTemplatesAnnotationComposer,
          $MessageTemplatesCreateCompanionBuilder,
          $MessageTemplatesUpdateCompanionBuilder,
          (
            MessageTemplate,
            BaseReferences<_$AppDatabase, MessageTemplates, MessageTemplate>,
          ),
          MessageTemplate,
          PrefetchHooks Function()
        > {
  $MessageTemplatesTableManager(_$AppDatabase db, MessageTemplates table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $MessageTemplatesFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $MessageTemplatesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $MessageTemplatesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> templateName = const Value.absent(),
                Value<String> templateBody = const Value.absent(),
                Value<int> isDefault = const Value.absent(),
              }) => MessageTemplatesCompanion(
                id: id,
                templateName: templateName,
                templateBody: templateBody,
                isDefault: isDefault,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String templateName,
                required String templateBody,
                Value<int> isDefault = const Value.absent(),
              }) => MessageTemplatesCompanion.insert(
                id: id,
                templateName: templateName,
                templateBody: templateBody,
                isDefault: isDefault,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $MessageTemplatesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      MessageTemplates,
      MessageTemplate,
      $MessageTemplatesFilterComposer,
      $MessageTemplatesOrderingComposer,
      $MessageTemplatesAnnotationComposer,
      $MessageTemplatesCreateCompanionBuilder,
      $MessageTemplatesUpdateCompanionBuilder,
      (
        MessageTemplate,
        BaseReferences<_$AppDatabase, MessageTemplates, MessageTemplate>,
      ),
      MessageTemplate,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $SettingsTableManager get settings =>
      $SettingsTableManager(_db, _db.settings);
  $RulesTableManager get rules => $RulesTableManager(_db, _db.rules);
  $ForwardQueueTableManager get forwardQueue =>
      $ForwardQueueTableManager(_db, _db.forwardQueue);
  $MessageHistoryTableManager get messageHistory =>
      $MessageHistoryTableManager(_db, _db.messageHistory);
  $EventLogsTableManager get eventLogs =>
      $EventLogsTableManager(_db, _db.eventLogs);
  $CachedContactsTableManager get cachedContacts =>
      $CachedContactsTableManager(_db, _db.cachedContacts);
  $MessageTemplatesTableManager get messageTemplates =>
      $MessageTemplatesTableManager(_db, _db.messageTemplates);
}
