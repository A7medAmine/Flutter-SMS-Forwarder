import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../database/app_database.dart';
import '../database/daos.dart';
import '../permissions/permissions_repository.dart';
import '../../features/forwarding/domain/forwarder.dart';
import '../../features/forwarding/data/sms_forwarder.dart';
import '../../features/forwarding/data/telegram_forwarder.dart';
import '../../features/forwarding/data/email_forwarder.dart';
import '../../features/rules/domain/rule_engine.dart';
import '../../features/contacts/domain/contact_service.dart';

final settingsDaoProvider = Provider<SettingsDao>((ref) {
  return SettingsDao(ref.watch(appDatabaseProvider));
});

final rulesDaoProvider = Provider<RulesDao>((ref) {
  return RulesDao(ref.watch(appDatabaseProvider));
});

final historyDaoProvider = Provider<HistoryDao>((ref) {
  return HistoryDao(ref.watch(appDatabaseProvider));
});

final forwardQueueDaoProvider = Provider<ForwardQueueDao>((ref) {
  return ForwardQueueDao(ref.watch(appDatabaseProvider));
});

final logsDaoProvider = Provider<LogsDao>((ref) {
  return LogsDao(ref.watch(appDatabaseProvider));
});

final contactsDaoProvider = Provider<ContactsDao>((ref) {
  return ContactsDao(ref.watch(appDatabaseProvider));
});

final templatesDaoProvider = Provider<TemplatesDao>((ref) {
  return TemplatesDao(ref.watch(appDatabaseProvider));
});

final smsForwarderProvider = Provider<SmsForwarder>((ref) => SmsForwarder(ref));
final telegramForwarderProvider = Provider<TelegramForwarder>((ref) => TelegramForwarder(ref));
final emailForwarderProvider = Provider<EmailForwarder>((ref) => EmailForwarder(ref));

final forwardersProvider = Provider<List<Forwarder>>((ref) {
  return [
    ref.watch(smsForwarderProvider),
    ref.watch(telegramForwarderProvider),
    ref.watch(emailForwarderProvider),
  ];
});

final ruleEngineProvider = Provider<RuleEngine>((ref) => RuleEngine(ref));
final contactServiceProvider = Provider<ContactService>((ref) => ContactService(ref));

final permissionsRepositoryProvider = Provider<PermissionsRepository>((ref) {
  return PermissionsRepository();
});
