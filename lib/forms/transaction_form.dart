import 'package:catatuang_flutter/blocs/transaction/transaction_bloc.dart';
import 'package:catatuang_flutter/blocs/transaction/transaction_event.dart';
import 'package:catatuang_flutter/blocs/transaction/transaction_state.dart';
import 'package:catatuang_flutter/models/transaction/transaction.dart';
import 'package:catatuang_flutter/models/wallet/wallet.dart';
import 'package:catatuang_flutter/models/workspace/workspace.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_it/get_it.dart';

class TransactionForm extends HookWidget {
  const TransactionForm({super.key, this.transaction, this.wallet, this.workspace});

  final Transaction? transaction;
  final Wallet? wallet;
  final Workspace? workspace;
  bool get isEditing => transaction != null;

  void save(BuildContext context, {required int amount, required String type, required String note}) {
    final bloc = context.read<TransactionBloc>();
    if (isEditing) {
      return bloc.add(
        TransactionEvent.update(transaction!.id, transaction!.copyWith(amount: amount, type: type, note: note)),
      );
    } else {
      bloc.add(TransactionEvent.create(Transaction.create(
        walletId: wallet?.id ?? '',
        amount: amount,
        type: type,
        note: note,
      ).copyWith(workspaceId: workspace?.id ?? '')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final amountController = useTextEditingController(text: transaction?.amount.toString());
    final noteController = useTextEditingController(text: transaction?.note);
    final typeController = useState<String>(transaction?.type ?? 'income');

    return BlocProvider.value(
      value: GetIt.I<TransactionBloc>(),
      child: Container(
        padding: const EdgeInsets.all(16.0),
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
              initialValue: typeController.value,
              onChanged: (value) => typeController.value = value!,
              items: const [
                DropdownMenuItem(value: 'income', child: Text('Income')),
                DropdownMenuItem(value: 'expense', child: Text('Expense')),
              ],
              decoration: const InputDecoration(
                labelText: 'Type',
                border: OutlineInputBorder(),
              ),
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
                    save(context, amount: amount, type: typeController.value, note: noteController.text);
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