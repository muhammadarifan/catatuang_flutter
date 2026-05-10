import 'package:catatuang_flutter/constant.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:pocketbase/pocketbase.dart';
import 'package:catatuang_flutter/models/transaction/transaction.dart';

class TransactionRepository {
  final PocketBase pb;

  TransactionRepository(this.pb);

  Future<Transaction> create(Transaction transaction) async {
    final activeWorkspace = await FlutterSecureStorage().read(
      key: Constant.activeWorkspaceId,
    );
    final data = transaction
        .copyWith(workspaceId: transaction.workspaceId.isNotEmpty ? transaction.workspaceId : activeWorkspace ?? '')
        .toJson();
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

  Future<List<Transaction>> getAll() async {
    final records = await pb.collection('transactions').getFullList();
    return records.map((r) => Transaction.fromJson(r.toJson())).toList();
  }
}
