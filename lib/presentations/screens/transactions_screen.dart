import 'package:catatuang_flutter/presentations/forms/transaction_form.dart';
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

  void showTransactionForm(
    BuildContext context,
    ValueNotifier<bool> isBottomSheetOpen, {
    Transaction? transaction,
  }) {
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

  @override
  Widget build(BuildContext context) {
    final isBottomSheetOpen = useState(false);
    final dateTimeFilter = useState<DateTime?>(null);

    final transactionBloc = useMemoized(
      () => ServiceLocator.getIt<TransactionBloc>(),
    );

    useEffect(() {
      transactionBloc.add(TransactionEvent.getAll());
      return null;
    }, []);

    useEffect(() {
      transactionBloc.add(
        TransactionEvent.getAll(dateFilter: dateTimeFilter.value),
      );
      return null;
    }, [dateTimeFilter.value]);

    return BlocProvider.value(
      value: transactionBloc,
      child: Scaffold(
        appBar: AppBar(title: const Text('Transactions')),
        body: Column(
          children: [
            // Row(
            //   children: [
            //     Switch(
            //       value: isShowAllData.value,
            //       onChanged: (value) {
            //         isShowAllData.value = value;
            //         if (value) {
            //           dateTimeFilter.value = null;
            //         } else {
            //           dateTimeFilter.value = DateTime.now();
            //         }
            //       },
            //     ),
            //     const Text('Show All'),
            //   ],
            // ),
            // DateFilter(
            //   onDateChanged: (dateTime) {
            //     dateTimeFilter.value = dateTime;
            //   },
            // ),
            Expanded(
              child: BlocBuilder<TransactionBloc, TransactionState>(
                builder: (context, state) {
                  return state.when(
                    initial: () => const Center(child: Text('Initializing...')),
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    success: (transactions, totalAmount) => ListView.builder(
                      itemCount: transactions.length,
                      itemBuilder: (context, index) {
                        final transaction = transactions[index];
                        final date = DateFormat(
                          'EEEE, dd MMMM yyyy',
                        ).format(transaction.created);
                        final numberFormatter = NumberFormat.currency(
                          locale: 'id',
                          symbol: 'Rp ',
                          decimalDigits: 0,
                        );
                        final amount = numberFormatter.format(
                          transaction.amount,
                        );
                        return Card(
                          clipBehavior: .antiAlias,
                          child: ListTile(
                            title: Text(transaction.note),
                            subtitle: Text(date),
                            trailing: Container(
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
                              child: Text(
                                transaction.type == 'in'
                                    ? '+$amount'
                                    : '-$amount',
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            onTap: () => showTransactionForm(
                              context,
                              isBottomSheetOpen,
                              transaction: transaction,
                            ),
                          ),
                        );
                      },
                    ),
                    error: (message) => Center(child: Text('Error: $message')),
                  );
                },
              ),
            ),
          ],
        ),
        floatingActionButton: BlocBuilder<TransactionBloc, TransactionState>(
          builder: (context, state) {
            if (isBottomSheetOpen.value) {
              return FloatingActionButton(
                onPressed: () => context.pop(),
                child: const Icon(Icons.close),
              );
            }
            return FloatingActionButton.extended(
              onPressed: () {
                if (isBottomSheetOpen.value) {
                  context.pop();
                } else {
                  showTransactionForm(context, isBottomSheetOpen);
                }
              },
              label: Builder(
                builder: (context) {
                  return state.maybeMap(
                    success: (state) {
                      final totalAmount = state.totalAmount;
                      final numberFormatter = NumberFormat.currency(
                        locale: 'id',
                        symbol: 'Rp ',
                        decimalDigits: 0,
                      );
                      return Text(numberFormatter.format(totalAmount));
                    },
                    orElse: () => CircularProgressIndicator(),
                  );
                },
              ),
              icon: Icon(Icons.add),
            );
          },
        ),
      ),
    );
  }
}
