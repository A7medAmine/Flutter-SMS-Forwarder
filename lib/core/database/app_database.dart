import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'app_database.g.dart';

const _encryptionKeyStorageKey = 'db_encryption_key';
const _dbFileName = 'sms_forward_pro.db';

Future<String> _generateAndStoreKey() async {
  const storage = FlutterSecureStorage();
  final existing = await storage.read(key: _encryptionKeyStorageKey);
  if (existing != null && existing.length == 64) return existing;

  final key = List.generate(
    32,
    (_) => (DateTime.now().microsecondsSinceEpoch % 256)
        .toRadixString(16)
        .padLeft(2, '0'),
  ).join();
  await storage.write(key: _encryptionKeyStorageKey, value: key);
  return key;
}

LazyDatabase _createDatabase() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final dbFile = File(p.join(dir.path, _dbFileName));

    final keyHex = await _generateAndStoreKey();

    return NativeDatabase.createInBackground(
      dbFile,
      setup: (db) {
        db.execute('PRAGMA key = "$keyHex"');
      },
    );
  });
}

@DriftDatabase(
  include: {'schema.drift'},
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_createDatabase());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _seedDefaultTemplate();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await customStatement('ALTER TABLE rules ADD COLUMN contact_list TEXT');
        await customStatement('ALTER TABLE rules ADD COLUMN otp_digit_lengths TEXT');
        await customStatement('ALTER TABLE rules ADD COLUMN selected_template_id INTEGER');
      }
      if (from < 3) {
        await customStatement('ALTER TABLE message_history ADD COLUMN destination_errors TEXT');
      }
    },
  );

  Future<void> _seedDefaultTemplate() async {
    final existing = await (select(messageTemplates)..where((t) => t.isDefault.equals(1))).get();
    if (existing.isEmpty) {
      await into(messageTemplates).insert(MessageTemplatesCompanion.insert(
        templateName: 'Default',
        templateBody: '📨 New SMS\n\nContact:\n{contact}\n\nNumber:\n{number}\n\nSIM:\n{sim}\n\nDate:\n{date}\n\nTime:\n{time}\n\nMessage:\n\n{message}',
        isDefault: const Value(1),
      ));
    }
  }
}

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});
