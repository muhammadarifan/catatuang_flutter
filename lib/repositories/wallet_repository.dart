import 'package:pocketbase/pocketbase.dart';
import 'package:catatuang_flutter/models/wallet/wallet.dart';

class WalletRepository {
  final PocketBase pb;

  WalletRepository(this.pb);

  Future<Wallet> create(Wallet wallet) async {
    final data = wallet.toJson();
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
    final records = await pb.collection('wallets').getFullList();
    return records.map((r) => Wallet.fromJson(r.toJson())).toList();
  }
}