import 'package:catatuang_flutter/blocs/auth/auth_bloc.dart';
import 'package:catatuang_flutter/blocs/auth/auth_event.dart';
import 'package:catatuang_flutter/blocs/auth/auth_state.dart';
import 'package:catatuang_flutter/blocs/transaction/transaction_bloc.dart';
import 'package:catatuang_flutter/blocs/transaction/transaction_event.dart';
import 'package:catatuang_flutter/blocs/transaction/transaction_state.dart';
import 'package:catatuang_flutter/formatters/rupiah_text_formatter.dart';
import 'package:catatuang_flutter/models/transaction/transaction.dart';
import 'package:catatuang_flutter/presentations/screens/transactions_screen.dart';
import 'package:catatuang_flutter/services/service_locator.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:intl/intl.dart';

class HomeScreen extends HookWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authBloc = useMemoized(() => ServiceLocator.getIt<AuthBloc>());
    final transactionBloc = useMemoized(
      () => ServiceLocator.getIt<TransactionBloc>(),
    );

    useEffect(() {
      transactionBloc.add(const TransactionEvent.getAll());
      return null;
    }, []);

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: authBloc),
        BlocProvider.value(value: transactionBloc),
      ],
      child: Scaffold(
        body: SingleChildScrollView(
          padding: const .all(16.0),
          child: Column(
            children: [
              HomeProfile(),
              BlocBuilder<TransactionBloc, TransactionState>(
                builder: (context, state) {
                  return state.when(
                    initial: () => const Center(child: Text('Initializing...')),
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    success: (transactions, totalAmount) =>
                        _buildSuccessView(context, transactions, totalAmount),
                    error: (message) => Center(child: Text('Error: //')),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessView(
    BuildContext context,
    List<Transaction> transactions,
    int totalAmount,
  ) {
    // Get recent transactions (last 5, sorted by created desc)
    final recentTransactions = transactions.toList()
      ..sort((a, b) => b.created.compareTo(a.created));
    final displayedTransactions = recentTransactions.take(5).toList();

    return Column(
      crossAxisAlignment: .start,
      children: [
        SizedBox(
          width: double.infinity,
          child: Card(
            child: Padding(
              padding: const .all(16.0),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  const Text(
                    'Total Balance',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    RupiahTextFormatter().format(totalAmount),
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: totalAmount >= 0 ? Colors.green : Colors.red,
                    ),
                  ),
                  SizedBox(
                    height: 200,
                    child: LineChart(
                      LineChartData(
                        gridData: const FlGridData(show: true),
                        titlesData: FlTitlesData(
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                final date =
                                    DateTime.fromMillisecondsSinceEpoch(
                                      value.toInt(),
                                    );
                                return Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Text(
                                    DateFormat('dd/MM').format(date),
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                );
                              },
                              interval: const Duration(
                                days: 7,
                              ).inMilliseconds.toDouble(),
                            ),
                          ),
                          leftTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                        ),
                        borderData: FlBorderData(show: true),
                        lineBarsData: () {
                          final sortedTransactions = transactions.toList()
                            ..sort((a, b) => a.created.compareTo(b.created));
                          final Map<DateTime, Map<String, double>> dailyTotals =
                              {};
                          for (final transaction in sortedTransactions) {
                            final date = DateTime(
                              transaction.created.year,
                              transaction.created.month,
                              transaction.created.day,
                            );
                            dailyTotals[date] ??= {'in': 0, 'out': 0};
                            if (transaction.type == 'in') {
                              dailyTotals[date]!['in'] =
                                  dailyTotals[date]!['in']! +
                                  transaction.amount.toDouble();
                            } else {
                              dailyTotals[date]!['out'] =
                                  dailyTotals[date]!['out']! +
                                  transaction.amount.toDouble();
                            }
                          }
                          final List<FlSpot> incomeSpots = [];
                          final List<FlSpot> expenseSpots = [];
                          double incomeBalance = 0;
                          double expenseBalance = 0;
                          final sortedDates = dailyTotals.keys.toList()..sort();
                          for (final date in sortedDates) {
                            incomeBalance += dailyTotals[date]!['in']!;
                            expenseBalance += dailyTotals[date]!['out']!;
                            final time = date.millisecondsSinceEpoch.toDouble();
                            incomeSpots.add(
                              FlSpot(time, dailyTotals[date]!['in']!),
                            );
                            expenseSpots.add(
                              FlSpot(time, dailyTotals[date]!['out']!),
                            );
                          }
                          return [
                            LineChartBarData(
                              spots: incomeSpots,
                              isCurved: true,
                              color: Colors.green,
                              barWidth: 2,
                            ),
                            LineChartBarData(
                              spots: expenseSpots,
                              isCurved: true,
                              color: Colors.red,
                              barWidth: 2,
                            ),
                          ];
                        }(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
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
              final amount = RupiahTextFormatter().format(transaction.amount);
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
    );
  }
}

class HomeProfile extends StatelessWidget {
  const HomeProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return Card(
          child: Container(
            padding: .all(16),
            child: Row(
              spacing: 8,
              children: [
                CircleAvatar(
                  child: Image.network(
                    state.maybeWhen(
                      authenticated: (user) => user.avatar ?? 'abc',
                      orElse: () => 'abc',
                    ),
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.person);
                    },
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Welcome back'),
                    Text(
                      state.maybeWhen(
                        authenticated: (user) => user.name,
                        orElse: () => '',
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                IconButton.filled(
                  icon: const Icon(Icons.logout),
                  onPressed: () {
                    context.read<AuthBloc>().add(const AuthEvent.logout());
                  },
                  tooltip: 'Logout',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
