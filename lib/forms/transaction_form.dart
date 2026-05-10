import 'package:catatuang_flutter/blocs/transaction/transaction_bloc.dart';
import 'package:catatuang_flutter/blocs/transaction/transaction_event.dart';
import 'package:catatuang_flutter/blocs/transaction/transaction_state.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_bloc.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_event.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_state.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_bloc.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_event.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_state.dart';
import 'package:catatuang_flutter/models/transaction/transaction.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_it/get_it.dart';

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

  @override
  Widget build(BuildContext context) {
    final amountController = useTextEditingController(
      text: transaction?.amount.toString(),
    );
    final noteController = useTextEditingController(text: transaction?.note);
    final typeState = useMemoized(() => ValueNotifier(transaction?.type));
    final walletState = useMemoized(() => ValueNotifier(transaction?.walletId));
    final workspaceState = useMemoized(() => ValueNotifier(transaction?.workspaceId));

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: GetIt.I<TransactionBloc>()),
        BlocProvider.value(
          value: GetIt.I<WalletBloc>()..add(WalletEvent.getAll()),
        ),
        BlocProvider.value(
          value: GetIt.I<WorkspaceBloc>()..add(WorkspaceEvent.getAll()),
        ),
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
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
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
            BlocBuilder<WorkspaceBloc, WorkspaceState>(
              builder: (context, state) {
                // 1. Extract the items first
                final List<DropdownMenuItem<String>>
                dropdownItems = state.maybeWhen(
                  success: (workspaces) => workspaces
                      .map(
                        (workspace) => DropdownMenuItem(
                          value: workspace.id,
                          child: Text(workspace.name),
                        ),
                      )
                      .toList(),
                  orElse: () => [
                    const DropdownMenuItem(
                      value: '',
                      child: Text('Loading...'),
                    ),
                  ],
                );

                return DropdownButtonFormField<String>(
                  // Use value instead of initialValue for better control with BLoC
                  initialValue: workspaceState.value,
                  onChanged: (value) {
                    if (value != null) {
                      workspaceState.value = value;
                    }
                  },
                  items: dropdownItems,
                  decoration: const InputDecoration(
                    labelText: 'Workspace',
                    border: OutlineInputBorder(),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            BlocBuilder<WalletBloc, WalletState>(
              builder: (context, state) {
                // 1. Extract the items first
                final List<DropdownMenuItem<String>>
                dropdownItems = state.maybeWhen(
                  success: (wallets) => wallets
                      .map(
                        (wallet) => DropdownMenuItem(
                          value: wallet.id,
                          child: Text(wallet.name),
                        ),
                      )
                      .toList(),
                  orElse: () => [
                    const DropdownMenuItem(
                      value:
                          '', // Make sure this matches your default state value if possible
                      child: Text('Loading...'),
                    ),
                  ],
                );

                return DropdownButtonFormField<String>(
                  // Use value instead of initialValue for better control with BLoC
                  initialValue: walletState.value,
                  onChanged: (value) {
                    if (value != null) {
                      walletState.value = value;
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
                return ElevatedButton(
                  onPressed: () {
                    final amount = int.tryParse(amountController.text);
                    if (amount == null) return;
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
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
