import 'package:catatuang_flutter/constant.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:intl/intl.dart';
import 'package:pocketbase/pocketbase.dart';
import 'package:catatuang_flutter/models/transaction/transaction.dart';

class TransactionRepository {
  final PocketBase pb;

  TransactionRepository(this.pb);

  Future<Transaction> create(Transaction transaction) async {
    final data = transaction.toJson();
    final record = await pb.collection('transactions').create(body: data);
    return Transaction.fromJson(record.toJson());
  }

  Future<Transaction> update(String id, Transaction transaction) async {
    final data = transaction.toJson();
    final record = await pb.collection('transactions').update(id, body: data);
    return Transaction.fromJson(record.toJson());
  }

  Future<void> delete(String id) async {
    await pb.collection('transactions').delete(id);
  }

  Future<List<Transaction>> getAll(DateTime? dateFilter) async {
    var filter = '';
    if (dateFilter != null) {
      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
      final startDateTimeFilter = dateFilter.copyWith(
        hour: 0,
        minute: 0,
        second: 0,
        millisecond: 0,
        microsecond: 0,
      );

      final endDateTimeFilter = dateFilter.copyWith(
        hour: 23,
        minute: 59,
        second: 59,
        millisecond: 999,
      );

      filter =
          'created >= "${formatter.format(startDateTimeFilter)}" && created <= "${formatter.format(endDateTimeFilter)}"';
    }
    print(filter);
    final records = await pb
        .collection('transactions')
        .getFullList(filter: filter);
    return records.map((r) => Transaction.fromJson(r.toJson())).toList();
  }
}
