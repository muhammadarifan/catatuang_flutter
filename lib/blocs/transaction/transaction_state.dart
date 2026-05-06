import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:catatuang_flutter/models/transaction/transaction.dart';

part 'transaction_state.freezed.dart';

@freezed
class TransactionState with _$TransactionState {
  const factory TransactionState.initial() = _Initial;
  const factory TransactionState.loading() = _Loading;
  const factory TransactionState.success(List<Transaction> transactions) =
      _Success;
  const factory TransactionState.error(String message) = _Error;
}
