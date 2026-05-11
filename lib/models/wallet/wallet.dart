import 'package:catatuang_flutter/blocs/active_workspace/active_workspace_bloc.dart';
import 'package:catatuang_flutter/helpers/pocketbase_helper.dart';
import 'package:catatuang_flutter/models/wallet_transaction_summary/wallet_transaction_summary.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:get_it/get_it.dart';

part 'wallet.freezed.dart';
part 'wallet.g.dart';

@freezed
abstract class Wallet with _$Wallet {
  factory Wallet({
    required String id,
    required String name,
    @JsonKey(name: 'workspace') required String workspaceId,
    required DateTime created,
    DateTime? updated,

    @JsonKey(includeFromJson: false, includeToJson: false)
    WalletTransactionSummary? transactionSummary,
  }) = _Wallet;

  factory Wallet.fromJson(Map<String, dynamic> json) => _$WalletFromJson(json);

  factory Wallet.create({required String name, required String workspaceId}) =>
      Wallet(
        id: PocketBaseHelper.generateId(),
        name: name,
        workspaceId: workspaceId,
        created: DateTime.now(),
        updated: DateTime.now(),
      );
}
