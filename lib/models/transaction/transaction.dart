import 'package:catatuang_flutter/helpers/pocketbase_helper.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction.freezed.dart';
part 'transaction.g.dart';

@freezed
abstract class Transaction with _$Transaction {
  factory Transaction({
    required String id,
    @JsonKey(name: 'wallet') required String walletId,
    @JsonKey(name: 'workspace') required String workspaceId,
    required int amount,
    required String type,
    required String note,
    required DateTime created,
    DateTime? updated,
  }) = _Transaction;

  factory Transaction.fromJson(Map<String, dynamic> json) =>
      _$TransactionFromJson(json);

  factory Transaction.create({
    required String walletId,
    required String workspaceId,
    required int amount,
    required String type,
    required String note,
  }) => Transaction(
    id: PocketBaseHelper.generateId(),
    walletId: walletId,
    workspaceId: workspaceId,
    amount: amount,
    type: type,
    note: note,
    created: DateTime.now(),
  );
}
