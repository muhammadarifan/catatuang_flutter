import 'package:catatuang_flutter/forms/transaction_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:catatuang_flutter/blocs/transaction/transaction_bloc.dart';
import 'package:catatuang_flutter/blocs/transaction/transaction_event.dart';
import 'package:catatuang_flutter/blocs/transaction/transaction_state.dart';
import 'package:catatuang_flutter/models/transaction/transaction.dart';
import 'package:catatuang_flutter/services/service_locator.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class TransactionsScreen extends HookWidget {
  const TransactionsScreen({super.key});

  void showTransactionForm(BuildContext context, ValueNotifier<bool> isBottomSheetOpen, {Transaction? transaction}) {
    final controller = showBottomSheet(
      context: context,
      enableDrag: true,
      builder: (context) => TransactionForm(transaction: transaction),
    );

    isBottomSheetOpen.value = true;

    controller.closed.then((_) {
      isBottomSheetOpen.value = false;
    });
  }

  void deleteTransaction(BuildContext context, String id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Transaction'),
        content: const Text(
          'Are you sure you want to delete this transaction?',
        ),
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
    final isBottomSheetOpen = useState(false);

    final transactionBloc = useMemoized(() => ServiceLocator.getIt<TransactionBloc>());

    useEffect(() {
      transactionBloc.add(TransactionEvent.getAll());
      return null;
    }, []);

    return BlocProvider.value(
      value: transactionBloc,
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
                    final date = DateFormat(
                      'dd MMM yyyy',
                    ).format(transaction.created);
                    return ListTile(
                      title: Row(
                        spacing: 4,
                        children: [
                          Container(
                            padding: const .symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: transaction.type == 'in'
                                  ? Colors.green
                                  : Colors.red,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(transaction.type.toUpperCase()),
                          ),
                          Text(transaction.amount.toString()),
                        ],
                      ),
                      subtitle: Text('Note: ${transaction.note}, Date: $date'),
                      // trailing: Row(
                      //   mainAxisSize: .min,
                      //   children: [
                      //     IconButton(
                      //       icon: const Icon(Icons.edit),
                      //       onPressed: () => showTransactionForm(
                      //         context,
                      //         transaction: transaction,
                      //       ),
                      //     ),
                      //     IconButton(
                      //       icon: const Icon(Icons.delete),
                      //       onPressed: () =>
                      //           deleteTransaction(context, transaction.id),
                      //     ),
                      //   ],
                      // ),
                    );
                  },
                ),
                error: (message) => Center(child: Text('Error: $message')),
              );
            },
          ),
          floatingActionButton: Builder(
            builder: (context) {
              return FloatingActionButton.small(
                onPressed: () {
                  if (isBottomSheetOpen.value) {
                    context.pop();
                  } else {
                    showTransactionForm(context, isBottomSheetOpen);
                  }
                },
                child: Icon(isBottomSheetOpen.value ? Icons.close : Icons.add),
              );
            },
          ),
        ),
    );
  }
}
