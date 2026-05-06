import 'package:catatuang_flutter/blocs/wallet/wallet_bloc.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_event.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_state.dart';
import 'package:catatuang_flutter/models/wallet/wallet.dart';
import 'package:catatuang_flutter/models/workspace/workspace.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_it/get_it.dart';

class WalletForm extends HookWidget {
  const WalletForm({super.key, this.wallet, this.workspace});

  final Wallet? wallet;
  final Workspace? workspace;
  bool get isEditing => wallet != null;

  void save(BuildContext context, {required String name}) {
    final bloc = context.read<WalletBloc>();
    if (isEditing) {
      return bloc.add(
        WalletEvent.update(wallet!.id, wallet!.copyWith(name: name)),
      );
    } else {
      bloc.add(
        WalletEvent.create(
          Wallet.create(name: name).copyWith(workspaceId: workspace?.id ?? ''),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final nameController = useTextEditingController(text: wallet?.name);

    return BlocProvider.value(
      value: GetIt.I<WalletBloc>(),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isEditing ? 'Edit Wallet' : 'Create Wallet',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Wallet Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            BlocBuilder<WalletBloc, WalletState>(
              builder: (context, state) {
                return ElevatedButton(
                  onPressed: () => save(context, name: nameController.text),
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
