import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:catatuang_flutter/models/transaction/transaction.dart';

part 'transaction_event.freezed.dart';

@freezed
class TransactionEvent with _$TransactionEvent {
  const factory TransactionEvent.create(Transaction transaction) = _Create;
  const factory TransactionEvent.update(String id, Transaction transaction) =
      _Update;
  const factory TransactionEvent.delete(String id) = _Delete;
  const factory TransactionEvent.getAll({DateTime? dateFilter}) = _GetAll;
}
