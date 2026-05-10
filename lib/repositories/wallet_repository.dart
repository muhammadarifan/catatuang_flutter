import 'package:catatuang_flutter/constant.dart';
import 'package:catatuang_flutter/models/wallet_transaction_summary/wallet_transaction_summary.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:pocketbase/pocketbase.dart';
import 'package:catatuang_flutter/models/wallet/wallet.dart';

class WalletRepository {
  final PocketBase pb;

  WalletRepository(this.pb);

  Future<Wallet> create(Wallet wallet) async {
    final activeWorkspace = await FlutterSecureStorage().read(
      key: Constant.activeWorkspaceId,
    );
    final data = wallet.copyWith(workspaceId: wallet.workspaceId.isNotEmpty ? wallet.workspaceId : activeWorkspace ?? '').toJson();
    final record = await pb.collection('wallets').create(body: data);
    return Wallet.fromJson(record.toJson());
  }

  Future<Wallet> update(String id, Wallet wallet) async {
    final data = wallet.toJson();
    final record = await pb.collection('wallets').update(id, body: data);
    return Wallet.fromJson(record.toJson());
  }

  Future<void> delete(String id) async {
    await pb.collection('wallets').delete(id);
  }

  Future<List<Wallet>> getAll() async {
    final result = await Future.wait([
      pb.collection('wallets').getFullList(),
      pb.collection('wallet_transaction_summary').getFullList(),
    ]);

    final records = result[0];
    final summary = result[1];

    final wallets = records.map((r) => Wallet.fromJson(r.toJson())).toList();

    for (var i = 0; i < wallets.length; i++) {
      wallets[i] = wallets[i].copyWith(
        transactionSummary: WalletTransactionSummary.fromJson(
          summary.where((s) => s.id == wallets[i].id).first.toJson(),
        ),
      );
    }

    return wallets;
  }
}
