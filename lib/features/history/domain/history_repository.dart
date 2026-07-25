import 'dart:convert';
import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/daos.dart';

class HistoryFilter {
  final String? searchQuery;
  final String? ruleName;
  final String? status;
  final String? destinationMethod;
  final DateTime? dateFrom;
  final DateTime? dateTo;
  final int? limit;
  final int? offset;

  const HistoryFilter({
    this.searchQuery,
    this.ruleName,
    this.status,
    this.destinationMethod,
    this.dateFrom,
    this.dateTo,
    this.limit,
    this.offset,
  });
}

class HistoryRepository {
  final Ref _ref;

  HistoryRepository(this._ref);

  Future<List<MessageHistoryData>> getFiltered(HistoryFilter filter) async {
    final db = _ref.read(appDatabaseProvider);
    final historyDao = HistoryDao(db);
    final rulesDao = RulesDao(db);

    final all = await historyDao.getAll(limit: 1000);
    await rulesDao.getAll();

    var filtered = all.toList();

    if (filter.searchQuery != null && filter.searchQuery!.isNotEmpty) {
      final q = filter.searchQuery!.toLowerCase();
      filtered = filtered.where((h) =>
        h.senderNumber.toLowerCase().contains(q) ||
        (h.contactName?.toLowerCase().contains(q) ?? false) ||
        h.messageBody.toLowerCase().contains(q)
      ).toList();
    }

    if (filter.status != null && filter.status != 'all') {
      filtered = filtered.where((h) => h.historyStatus == filter.status).toList();
    }

    if (filter.destinationMethod != null && filter.destinationMethod != 'all') {
      filtered = filtered.where((h) =>
        (h.destinationsAttempted ?? '').contains(filter.destinationMethod!)
      ).toList();
    }

    if (filter.dateFrom != null) {
      filtered = filtered.where((h) => h.createdAt >= filter.dateFrom!.millisecondsSinceEpoch).toList();
    }
    if (filter.dateTo != null) {
      filtered = filtered.where((h) => h.createdAt <= filter.dateTo!.millisecondsSinceEpoch).toList();
    }

    if (filter.limit != null) {
      filtered = filtered.take(filter.limit!).toList();
    }

    return filtered;
  }

  Future<void> deleteById(int id) async {
    final db = _ref.read(appDatabaseProvider);
    final historyDao = HistoryDao(db);
    await historyDao.deleteById(id);
  }

  Future<void> deleteBefore(DateTime date) async {
    final db = _ref.read(appDatabaseProvider);
    final dao = HistoryDao(db);
    final all = await dao.getAll();
    final cutoff = date.millisecondsSinceEpoch;
    for (final h in all) {
      if (h.createdAt < cutoff) {
        await dao.deleteById(h.id);
      }
    }
  }

  Future<void> deleteAll() async {
    final db = _ref.read(appDatabaseProvider);
    final dao = HistoryDao(db);
    final all = await dao.getAll();
    for (final h in all) {
      await dao.deleteById(h.id);
    }
  }

  Future<String> exportCsv(HistoryFilter filter) async {
    final items = await getFiltered(filter);
    final buffer = StringBuffer();
    buffer.writeln('ID,Contact,Sender,Body,Status,Destinations,DestinationStatus,Errors,ReceivedAt');
    for (final h in items) {
      final line = [
        h.id,
        _escapeCsv(h.contactName ?? ''),
        _escapeCsv(h.senderNumber),
        _escapeCsv(h.messageBody),
        h.historyStatus,
        h.destinationsAttempted ?? '',
        h.destinationStatus ?? '',
        _escapeCsv(h.destinationErrors ?? ''),
        DateTime.fromMillisecondsSinceEpoch(h.createdAt).toIso8601String(),
      ].join(',');
      buffer.writeln(line);
    }
    return buffer.toString();
  }

  Future<String> exportJson(HistoryFilter filter) async {
    final items = await getFiltered(filter);
    final list = items.map((h) => {
      'id': h.id,
      'contact_name': h.contactName,
      'sender_number': h.senderNumber,
      'message_body': h.messageBody,
      'status': h.historyStatus,
      'destinations_attempted': h.destinationsAttempted,
      'destination_status': h.destinationStatus,
      'destination_errors': h.destinationErrors,
      'received_at': DateTime.fromMillisecondsSinceEpoch(h.createdAt).toIso8601String(),
    }).toList();
    return const JsonEncoder.withIndent('  ').convert(list);
  }

  Future<void> shareExport(String content, String fileName) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$fileName');
    await file.writeAsString(content);
    await SharePlus.instance.share(ShareParams(files: [XFile(file.path)], text: 'History Export'));
  }

  String _escapeCsv(String s) {
    if (s.contains(',') || s.contains('"') || s.contains('\n')) {
      return '"${s.replaceAll('"', '""')}"';
    }
    return s;
  }

  Future<int> countForDashboard({required String status, required bool today}) async {
    final db = _ref.read(appDatabaseProvider);
    final dao = HistoryDao(db);
    final all = await dao.getAll();
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    return all.where((h) {
      if (today && h.createdAt < startOfDay.millisecondsSinceEpoch) return false;
      if (status == 'sent') return (h.destinationStatus ?? '').contains('sent');
      if (status == 'failed') return (h.destinationStatus ?? '').contains('failed');
      if (status == 'pending') return (h.destinationStatus ?? '').contains('pending');
      return h.historyStatus == status;
    }).length;
  }
}

final historyRepositoryProvider = Provider<HistoryRepository>((ref) => HistoryRepository(ref));
