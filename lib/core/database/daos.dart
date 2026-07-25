import 'package:drift/drift.dart';
import 'app_database.dart';

class SettingsDao extends DatabaseAccessor<AppDatabase> {
  SettingsDao(super.db);

  Future<List<Setting>> getAll() => select(db.settings).get();

  Future<String?> get(String key) async {
    final row = await (select(db.settings)
          ..where((t) => t.settingKey.equals(key)))
        .getSingleOrNull();
    return row?.value;
  }

  Future<void> set(String key, String value, {String type = 'string'}) async {
    await into(db.settings).insertOnConflictUpdate(
      SettingsCompanion(
        settingKey: Value(key),
        value: Value(value),
        type: Value(type),
      ),
    );
  }

  Future<void> remove(String key) async {
    await (delete(db.settings)..where((t) => t.settingKey.equals(key))).go();
  }
}

class RulesDao extends DatabaseAccessor<AppDatabase> {
  RulesDao(super.db);

  Future<List<Rule>> getAll() => select(db.rules).get();

  Future<Rule?> getById(int id) =>
      (select(db.rules)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<int> insert(RulesCompanion rule) => into(db.rules).insert(rule);

  Future<bool> updateRule(RulesCompanion rule) =>
      update(db.rules).replace(rule);

  Future<int> deleteById(int id) =>
      (delete(db.rules)..where((t) => t.id.equals(id))).go();

  Future<List<Rule>> getEnabled() async {
    final rules = await (select(db.rules)..where((t) => t.isEnabled.equals(1))).get();
    rules.sort((a, b) => b.priority.compareTo(a.priority));
    return rules;
  }

  Future<void> updateEnabled(int id, bool enabled) async {
    await (update(db.rules)..where((t) => t.id.equals(id)))
        .write(RulesCompanion(isEnabled: Value(enabled ? 1 : 0)));
  }
}

class ForwardQueueDao extends DatabaseAccessor<AppDatabase> {
  ForwardQueueDao(super.db);

  Future<List<ForwardQueueData>> getAll() => select(db.forwardQueue).get();

  Future<List<ForwardQueueData>> getPending() =>
      (select(db.forwardQueue)
            ..where((t) => t.queueStatus.equals('pending')))
          .get();

  Future<int> insert(ForwardQueueCompanion entry) =>
      into(db.forwardQueue).insert(entry);

  Future<bool> updateStatus(ForwardQueueCompanion entry) =>
      update(db.forwardQueue).replace(entry);

  Future<int> countPending() =>
      (select(db.forwardQueue)
            ..where((t) => t.queueStatus.equals('pending')))
          .get()
          .then((r) => r.length);
}

class HistoryDao extends DatabaseAccessor<AppDatabase> {
  HistoryDao(super.db);

  Future<List<MessageHistoryData>> getAll({int? limit}) {
    final query = select(db.messageHistory)
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
    if (limit != null) query.limit(limit);
    return query.get();
  }

  Future<MessageHistoryData?> getById(int id) =>
      (select(db.messageHistory)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<int> insert(MessageHistoryCompanion entry) =>
      into(db.messageHistory).insert(entry);

  Future<int> countToday() {
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);
    final startMs = startOfDay.millisecondsSinceEpoch;
    return (select(db.messageHistory)
          ..where((t) => t.createdAt.isBiggerOrEqual(Constant(startMs))))
        .get()
        .then((r) => r.length);
  }

  Future<int> deleteById(int id) =>
      (delete(db.messageHistory)..where((t) => t.id.equals(id))).go();

  Future<MessageHistoryData?> lastReceived() =>
      (select(db.messageHistory)
            ..where((t) => t.historyStatus.equals('received'))
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
            ..limit(1))
          .getSingleOrNull();
}

class LogsDao extends DatabaseAccessor<AppDatabase> {
  LogsDao(super.db);

  Future<int> insert(EventLogsCompanion entry) =>
      into(db.eventLogs).insert(entry);

  Future<List<EventLog>> getAll({int? limit}) {
    final query = select(db.eventLogs)
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
    if (limit != null) query.limit(limit);
    return query.get();
  }
}

class ContactsDao extends DatabaseAccessor<AppDatabase> {
  ContactsDao(super.db);

  Future<List<CachedContact>> getAll() => select(db.cachedContacts).get();

  Future<int> insert(CachedContactsCompanion entry) =>
      into(db.cachedContacts).insert(entry);

  Future<int> deleteById(int id) =>
      (delete(db.cachedContacts)..where((t) => t.id.equals(id))).go();
}

class TemplatesDao extends DatabaseAccessor<AppDatabase> {
  TemplatesDao(super.db);

  Future<List<MessageTemplate>> getAll() => select(db.messageTemplates).get();

  Future<MessageTemplate?> getById(int id) =>
      (select(db.messageTemplates)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<MessageTemplate?> getDefault() =>
      (select(db.messageTemplates)..where((t) => t.isDefault.equals(1)))
          .getSingleOrNull();

  Future<int> insert(MessageTemplatesCompanion entry) =>
      into(db.messageTemplates).insert(entry);

  Future<bool> updateTemplate(MessageTemplatesCompanion entry) =>
      update(db.messageTemplates).replace(entry);

  Future<int> deleteById(int id) =>
      (delete(db.messageTemplates)..where((t) => t.id.equals(id))).go();
}
