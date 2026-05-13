import 'package:catatuang_flutter/blocs/transaction/transaction_bloc.dart';
import 'package:catatuang_flutter/blocs/transaction/transaction_event.dart';
import 'package:catatuang_flutter/blocs/transaction/transaction_state.dart';
import 'package:catatuang_flutter/models/transaction/transaction.dart';
import 'package:catatuang_flutter/presentations/screens/transactions_screen.dart';
import 'package:catatuang_flutter/services/service_locator.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:pocketbase/pocketbase.dart';

class HomeScreen extends HookWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transactionBloc = useMemoized(
      () => ServiceLocator.getIt<TransactionBloc>(),
    );

    useEffect(() {
      transactionBloc.add(const TransactionEvent.getAll());
      return null;
    }, []);

    final pb = GetIt.I<PocketBase>();

    return BlocProvider.value(
      value: transactionBloc,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Home'),
          actions: [
            IconButton(
              onPressed: () {
                pb.authStore.clear();
                context.go('/login');
              },
              icon: const Icon(Icons.logout),
            ),
            IconButton(
              onPressed: () {
                showAboutDialog(
                  context: context,
                  applicationName: "Catatuang",
                  applicationVersion: "1.0.4",
                  applicationLegalese: "Copyright © 2026 Catatuang",
                  children: [
                    const Text(
                      "Catatuang is a personal finance app that helps you track your expenses and income.",
                    ),
                    const Text("It is built with Flutter and Pocketbase."),
                  ],
                );
              },
              icon: const Icon(Icons.people),
            ),
          ],
        ),
        body: BlocBuilder<TransactionBloc, TransactionState>(
          builder: (context, state) {
            return state.when(
              initial: () => const Center(child: Text('Initializing...')),
              loading: () => const Center(child: CircularProgressIndicator()),
              success: (transactions, totalAmount) =>
                  _buildSuccessView(context, transactions, totalAmount),
              error: (message) => Center(child: Text('Error: $message')),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSuccessView(
    BuildContext context,
    List<Transaction> transactions,
    int totalAmount,
  ) {
    final numberFormatter = NumberFormat.currency(
      locale: 'id',
      symbol: 'Rp ',
      decimalDigits: 0,
    );

    // Calculate totals
    int totalIncome = 0;
    int totalExpense = 0;
    for (var transaction in transactions) {
      if (transaction.type == 'in') {
        totalIncome += transaction.amount;
      } else {
        totalExpense += transaction.amount;
      }
    }

    // Get recent transactions (last 5, sorted by created desc)
    final recentTransactions = transactions.toList()
      ..sort((a, b) => b.created.compareTo(a.created));
    final displayedTransactions = recentTransactions.take(5).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Balance Card
          Card(
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total Balance',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    numberFormatter.format(totalAmount),
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: totalAmount >= 0 ? Colors.green : Colors.red,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Income vs Expense Chart
          Card(
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Income vs Expense',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 200,
                    child: PieChart(
                      PieChartData(
                        sections: [
                          if (totalIncome > 0)
                            PieChartSectionData(
                              value: totalIncome.toDouble(),
                              color: Colors.green,
                              title:
                                  'Income\n${numberFormatter.format(totalIncome)}',
                              radius: 60,
                              titleStyle: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          if (totalExpense > 0)
                            PieChartSectionData(
                              value: totalExpense.toDouble(),
                              color: Colors.red,
                              title:
                                  'Expense\n${numberFormatter.format(totalExpense)}',
                              radius: 60,
                              titleStyle: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                        ],
                        centerSpaceRadius: 40,
                        sectionsSpace: 2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Recent Transactions
          const Text(
            'Recent Transactions',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          if (displayedTransactions.isEmpty)
            const Center(child: Text('No transactions yet'))
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: displayedTransactions.length,
              itemBuilder: (context, index) {
                final transaction = displayedTransactions[index];
                final date = DateFormat(
                  'dd MMM yyyy',
                ).format(transaction.created);
                final amount = numberFormatter.format(transaction.amount);
                return Card(
                  child: ListTile(
                    title: Text(transaction.note),
                    subtitle: Text(date),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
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
                        transaction.type == 'in' ? '+$amount' : '-$amount',
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    onTap: () => TransactionsScreen().showTransactionForm(
                      context,
                      ValueNotifier(false),
                      transaction: transaction,
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
