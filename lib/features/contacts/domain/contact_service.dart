import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/daos.dart';
import '../../../core/permissions/permissions_repository.dart';

class ContactService {
  final Ref _ref;

  ContactService(this._ref);

  Future<List<CachedContact>> getCachedContacts() async {
    final db = _ref.read(appDatabaseProvider);
    final contactsDao = ContactsDao(db);
    return contactsDao.getAll();
  }

  Future<void> syncDeviceContacts() async {
    final permRepo = _ref.read(permissionsRepositoryProvider);
    final status = await permRepo.getContactsPermission();

    if (status != PermissionStatus.granted) {
      final result = await permRepo.requestContactsPermission();
      if (result != PermissionStatus.granted) return;
    }

    // TODO(phase-3): read device contacts via platform channel
    // For now, the cached contacts table is populated through the rule editor
  }

  Future<void> addManualContact(String name, String number) async {
    final db = _ref.read(appDatabaseProvider);
    final contactsDao = ContactsDao(db);
    final existing = await contactsDao.getAll();
    if (existing.any((c) => c.phoneNumber == number)) return;

    await contactsDao.insert(CachedContactsCompanion.insert(
      contactName: name,
      phoneNumber: number,
    ));
  }

  Future<void> deleteContact(int id) async {
    final db = _ref.read(appDatabaseProvider);
    final contactsDao = ContactsDao(db);
    await contactsDao.deleteById(id);
  }

  Future<String?> findContactName(String number) async {
    final db = _ref.read(appDatabaseProvider);
    final contactsDao = ContactsDao(db);
    final contacts = await contactsDao.getAll();
    final match = contacts.where((c) => number.contains(c.phoneNumber) || c.phoneNumber.contains(number)).firstOrNull;
    return match?.contactName;
  }
}

final contactServiceProvider = Provider<ContactService>((ref) => ContactService(ref));
