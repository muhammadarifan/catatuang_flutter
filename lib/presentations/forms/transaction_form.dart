import 'package:catatuang_flutter/blocs/transaction/transaction_bloc.dart';
import 'package:catatuang_flutter/blocs/transaction/transaction_event.dart';
import 'package:catatuang_flutter/blocs/transaction/transaction_state.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_bloc.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_event.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_state.dart';
import 'package:catatuang_flutter/formatters/rupiah_text_formatter.dart';
import 'package:catatuang_flutter/models/transaction/transaction.dart';
import 'package:catatuang_flutter/models/wallet/wallet.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

class TransactionForm extends HookWidget {
  const TransactionForm({super.key, this.transaction});

  final Transaction? transaction;
  bool get isEditing => transaction != null;

  void save(
    BuildContext context, {
    required int amount,
    required String type,
    required String walletId,
    required String workspaceId,
    required String note,
  }) {
    final bloc = context.read<TransactionBloc>();
    if (isEditing) {
      return bloc.add(
        TransactionEvent.update(
          transaction!.id,
          transaction!.copyWith(
            amount: amount,
            type: type,
            walletId: walletId,
            workspaceId: workspaceId,
            note: note,
          ),
        ),
      );
    } else {
      bloc.add(
        TransactionEvent.create(
          Transaction.create(
            walletId: walletId,
            workspaceId: workspaceId,
            amount: amount,
            type: type,
            note: note,
          ),
        ),
      );
    }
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
    final transactionBloc = useMemoized(() => GetIt.I<TransactionBloc>());
    final walletBloc = useMemoized(() => GetIt.I<WalletBloc>());
    final amountController = useTextEditingController(
      text: RupiahTextFormatter().format(transaction?.amount ?? 0),
    );
    final noteController = useTextEditingController(text: transaction?.note);
    final typeState = useMemoized(() => ValueNotifier(transaction?.type));
    final walletState = useMemoized(() => ValueNotifier(transaction?.walletId));
    final workspaceState = useMemoized(
      () => ValueNotifier(transaction?.workspaceId),
    );

    useEffect(() {
      walletBloc.add(WalletEvent.getAll());

      return null;
    }, []);

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: transactionBloc),
        BlocProvider.value(value: walletBloc),
      ],
      child: Container(
        padding: const .all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isEditing ? 'Edit Transaction' : 'Create Transaction',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: amountController,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                RupiahTextFormatter(),
              ],
              decoration: const InputDecoration(
                labelText: 'Amount',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: typeState.value,
              onChanged: (value) => typeState.value = value!,
              items: const [
                DropdownMenuItem(value: 'in', child: Text('In')),
                DropdownMenuItem(value: 'out', child: Text('Out')),
              ],
              decoration: const InputDecoration(
                labelText: 'Type',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            BlocBuilder<WalletBloc, WalletState>(
              builder: (context, state) {
                // 1. Extract the items first
                var wallets = <Wallet>[];
                final List<DropdownMenuItem<String>> dropdownItems = state
                    .maybeWhen(
                      success: (state) {
                        wallets = state;
                        return wallets
                            .map(
                              (wallet) => DropdownMenuItem(
                                value: wallet.id,
                                child: Text(wallet.name),
                              ),
                            )
                            .toList();
                      },
                      orElse: () => [
                        DropdownMenuItem(
                          value: walletState.value,
                          child: Text('Loading...'),
                        ),
                      ],
                    );

                return DropdownButtonFormField<String>(
                  initialValue: walletState.value,
                  onChanged: (value) {
                    if (value != null) {
                      final selectedWallet = wallets.firstWhere(
                        (wallet) => wallet.id == value,
                      );
                      walletState.value = value;
                      workspaceState.value = selectedWallet.workspaceId;
                    }
                  },
                  items: dropdownItems,
                  decoration: const InputDecoration(
                    labelText: 'Wallet',
                    border: OutlineInputBorder(),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: noteController,
              decoration: const InputDecoration(
                labelText: 'Note',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            BlocBuilder<TransactionBloc, TransactionState>(
              builder: (context, state) {
                return Row(
                  spacing: 8,
                  children: [
                    if (isEditing)
                      SizedBox(
                        height: 48,
                        child: FilledButton.icon(
                          onPressed: () =>
                              deleteTransaction(context, transaction!.id),
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                          ),
                          icon: const Icon(Icons.delete),
                          label: const Text('Delete'),
                        ),
                      ),
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: OutlinedButton(
                          onPressed: () {
                            final amount = RupiahTextFormatter.parse(
                              amountController.text,
                            );
                            save(
                              context,
                              amount: amount,
                              type: typeState.value!,
                              walletId: walletState.value!,
                              workspaceId: workspaceState.value!,
                              note: noteController.text,
                            );
                          },
                          child: Text(isEditing ? 'Update' : 'Create'),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
