import 'package:catatuang_flutter/forms/transaction_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:catatuang_flutter/blocs/transaction/transaction_bloc.dart';
import 'package:catatuang_flutter/blocs/transaction/transaction_event.dart';
import 'package:catatuang_flutter/blocs/transaction/transaction_state.dart';
import 'package:catatuang_flutter/models/transaction/transaction.dart';
import 'package:catatuang_flutter/services/service_locator.dart';
import 'package:go_router/go_router.dart';

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  void showTransactionForm(BuildContext context, {Transaction? transaction}) {
    showBottomSheet(
      context: context,
      enableDrag: true,
      builder: (context) => TransactionForm(transaction: transaction),
    );
  }

  void deleteTransaction(BuildContext context, String id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Transaction'),
        content: const Text('Are you sure you want to delete this transaction?'),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<TransactionBloc>().add(TransactionEvent.delete(id));
              context.pop();
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: ServiceLocator.getIt<TransactionBloc>()..add(TransactionEvent.getAll()),
      child: BlocListener<TransactionBloc, TransactionState>(
        listener: (context, state) {
          // Close bottom sheet on success
          state.whenOrNull(success: (_) => context.pop());
        },
        child: Scaffold(
          appBar: AppBar(title: const Text('Transactions')),
          body: BlocBuilder<TransactionBloc, TransactionState>(
            builder: (context, state) {
              return state.when(
                initial: () => const Center(child: Text('Initializing...')),
                loading: () => const Center(child: CircularProgressIndicator()),
                success: (transactions) => ListView.builder(
                  itemCount: transactions.length,
                  itemBuilder: (context, index) {
                    final transaction = transactions[index];
                    return ListTile(
                      title: Text('${transaction.amount} - ${transaction.type}'),
                      subtitle: Text(
                        'Note: ${transaction.note}, Created: ${transaction.created.toString()}',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () => showTransactionForm(
                              context,
                              transaction: transaction,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () =>
                                deleteTransaction(context, transaction.id),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                error: (message) => Center(child: Text('Error: $message')),
              );
            },
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => showTransactionForm(context),
            child: const Icon(Icons.add),
          ),
        ),
      ),
    );
  }
}