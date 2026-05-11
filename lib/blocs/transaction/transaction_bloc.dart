import 'package:bloc/bloc.dart';
import 'package:catatuang_flutter/blocs/transaction/transaction_event.dart';
import 'package:catatuang_flutter/blocs/transaction/transaction_state.dart';
import 'package:catatuang_flutter/models/transaction/transaction.dart';
import 'package:catatuang_flutter/repositories/transaction_repository.dart';

class TransactionBloc extends Bloc<TransactionEvent, TransactionState> {
  final TransactionRepository transactionRepository;

  DateTime? dateFilter;

  TransactionBloc(this.transactionRepository)
    : super(const TransactionState.initial()) {
    on<TransactionEvent>((event, emit) async {
      await event.when(
        create: (transaction) => _onCreate(transaction, emit),
        update: (id, transaction) => _onUpdate(id, transaction, emit),
        delete: (id) => _onDelete(id, emit),
        getAll: (dateTime) => _onGetAll(dateTime, emit),
      );
    });
  }

  Future<void> _onCreate(
    Transaction transaction,
    Emitter<TransactionState> emit,
  ) async {
    emit(const TransactionState.loading());
    try {
      await transactionRepository.create(transaction);
      final transactions = await transactionRepository.getAll(dateFilter);
      emit(
        TransactionState.success(
          transactions,
          calculatetotalAmount(transactions),
        ),
      );
    } catch (e) {
      emit(TransactionState.error(e.toString()));
    }
  }

  Future<void> _onUpdate(
    String id,
    Transaction transaction,
    Emitter<TransactionState> emit,
  ) async {
    emit(const TransactionState.loading());
    try {
      await transactionRepository.update(id, transaction);
      final transactions = await transactionRepository.getAll(dateFilter);
      emit(
        TransactionState.success(
          transactions,
          calculatetotalAmount(transactions),
        ),
      );
    } catch (e) {
      emit(TransactionState.error(e.toString()));
    }
  }

  Future<void> _onDelete(String id, Emitter<TransactionState> emit) async {
    emit(const TransactionState.loading());
    try {
      await transactionRepository.delete(id);
      final transactions = await transactionRepository.getAll(dateFilter);
      emit(
        TransactionState.success(
          transactions,
          calculatetotalAmount(transactions),
        ),
      );
    } catch (e) {
      emit(TransactionState.error(e.toString()));
    }
  }

  Future<void> _onGetAll(
    DateTime? dateTime,
    Emitter<TransactionState> emit,
  ) async {
    emit(const TransactionState.loading());
    try {
      dateFilter = dateTime;
      final transactions = await transactionRepository.getAll(dateFilter);
      emit(
        TransactionState.success(
          transactions,
          calculatetotalAmount(transactions),
        ),
      );
    } catch (e) {
      emit(TransactionState.error(e.toString()));
    }
  }

  int calculatetotalAmount(List<Transaction> transactions) {
    int totalAmount = 0;
    for (var transaction in transactions) {
      if (transaction.type == 'in') {
        totalAmount += transaction.amount;
      } else {
        totalAmount -= transaction.amount;
      }
    }
    return totalAmount;
  }
}
