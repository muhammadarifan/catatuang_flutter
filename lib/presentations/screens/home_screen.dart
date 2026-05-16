import 'package:awesome_extensions/awesome_extensions.dart';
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
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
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
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          state.whenOrNull(unauthenticated: () => context.go('/login'));
        },
        child: Scaffold(
          backgroundColor: context.colorScheme.primary,
          body: Column(
            children: [
              HomeProfile(),
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                  ),
                  padding: const .all(16.0),
                  child: BlocBuilder<TransactionBloc, TransactionState>(
                    builder: (context, state) {
                      return state.when(
                        initial: () =>
                            const Center(child: Text('Initializing...')),
                        loading: () =>
                            const Center(child: CircularProgressIndicator()),
                        success: (transactions, totalAmount) =>
                            _buildSuccessView(
                              context,
                              transactions,
                              totalAmount,
                            ),
                        error: (message) => Center(child: Text('Error: //')),
                      );
                    },
                  ),
                ),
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

    // Calculate totals for progress bars
    final sortedTransactions = transactions.toList()
      ..sort((a, b) => a.created.compareTo(b.created));
    final Map<DateTime, Map<String, double>> dailyTotals = {};
    for (final transaction in sortedTransactions) {
      final date = DateTime(
        transaction.created.year,
        transaction.created.month,
        transaction.created.day,
      );
      dailyTotals[date] ??= {'in': 0, 'out': 0};
      if (transaction.type == 'in') {
        dailyTotals[date]!['in'] =
            dailyTotals[date]!['in']! + transaction.amount.toDouble();
      } else {
        dailyTotals[date]!['out'] =
            dailyTotals[date]!['out']! + transaction.amount.toDouble();
      }
    }
    final totalIncome = dailyTotals.values.fold(
      0.0,
      (sum, day) => sum + day['in']!,
    );
    final totalExpense = dailyTotals.values.fold(
      0.0,
      (sum, day) => sum + day['out']!,
    );
    final total = totalIncome + totalExpense;

    return Column(
      crossAxisAlignment: .start,
      children: [
        SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const .all(16.0),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                const Text(
                  'Total Balance',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  RupiahTextFormatter().format(totalAmount),
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: totalAmount >= 0 ? Colors.green : Colors.red,
                  ),
                ),
                SizedBox(height: 8),
                if (total == 0)
                  const Text('No income or expense data')
                else
                  Column(
                    crossAxisAlignment: .start,
                    children: [
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Container(
                            padding: const .symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              '+ ${RupiahTextFormatter().format(totalIncome.toInt())}',
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                          Container(
                            padding: const .symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              '- ${RupiahTextFormatter().format(totalExpense.toInt())}',
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Container(
                        height: 20,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.grey[300],
                        ),
                        child: Row(
                          children: [
                            Flexible(
                              flex: (totalIncome / total * 1000).toInt(),
                              child: Container(
                                decoration: const BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    bottomLeft: Radius.circular(10),
                                  ),
                                ),
                              ),
                            ),
                            Flexible(
                              flex: (totalExpense / total * 1000).toInt(),
                              child: Container(
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.only(
                                    topRight: Radius.circular(10),
                                    bottomRight: Radius.circular(10),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
              ],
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
          ListView.separated(
            shrinkWrap: true,
            itemCount: displayedTransactions.length,
            itemBuilder: (context, index) {
              final transaction = displayedTransactions[index];
              final date = DateFormat(
                'EEEE, dd MMM yyyy',
              ).format(transaction.created);
              final amount = RupiahTextFormatter().format(transaction.amount);

              return ListTile(
                leading: transaction.type == 'in'
                    ? const Icon(Icons.arrow_upward, color: Colors.green)
                    : const Icon(Icons.arrow_downward, color: Colors.red),
                title: Text(
                  transaction.note,
                  style: context.textTheme.bodyLarge,
                ),
                subtitle: Text(
                  date,
                  style: context.textTheme.labelSmall?.copyWith(
                    color: Colors.grey,
                  ),
                ),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: transaction.type == 'in' ? Colors.green : Colors.red,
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
              );
            },
            separatorBuilder: (BuildContext context, int index) {
              return Container(height: 1, color: Colors.grey[300]);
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
        return Container(
          height: 120,
          padding: .all(16),
          child: Row(
            spacing: 8,
            children: [
              Builder(
                builder: (context) {
                  final imageUrl = state.maybeWhen(
                    authenticated: (user) => user.avatar,
                    orElse: () => null,
                  );
                  return CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.grey.shade200,
                    backgroundImage: imageUrl != null
                        ? NetworkImage(imageUrl)
                        : null,
                    child: imageUrl == null ? Icon(Icons.person) : null,
                  );
                },
              ),
              Column(
                crossAxisAlignment: .start,
                mainAxisAlignment: .center,
                children: [
                  Text(
                    state.maybeWhen(
                      authenticated: (user) => user.name,
                      orElse: () => '',
                    ),
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(color: Colors.white),
                  ),
                  Text(
                    state.maybeWhen(
                      authenticated: (user) => user.email ?? '',
                      orElse: () => '',
                    ),
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: Colors.white),
                  ),
                ],
              ),
              const Spacer(),
              IconButton.filled(
                icon: const Icon(Icons.notifications),
                onPressed: () {
                  context.showSnackBar(message: 'Notifications is coming soon');
                },
                tooltip: 'Logout',
              ),
            ],
          ),
        );
      },
    );
  }
}
