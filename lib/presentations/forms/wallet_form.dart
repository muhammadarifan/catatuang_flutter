import 'package:catatuang_flutter/blocs/wallet/wallet_bloc.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_event.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_state.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_bloc.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_state.dart';
import 'package:catatuang_flutter/models/wallet/wallet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

class WalletForm extends HookWidget {
  const WalletForm({super.key, this.wallet, this.workspaceId});

  final Wallet? wallet;
  final String? workspaceId;
  bool get isEditing => wallet != null;

  void save(
    BuildContext context, {
    required String name,
    required String workspaceId,
  }) {
    final bloc = context.read<WalletBloc>();
    if (isEditing) {
      return bloc.add(
        WalletEvent.update(
          wallet!.id,
          wallet!.copyWith(name: name, workspaceId: workspaceId),
        ),
      );
    } else {
      bloc.add(
        WalletEvent.create(Wallet.create(name: name, workspaceId: workspaceId)),
      );
    }
  }

  void deleteWallet(BuildContext context, String id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Wallet'),
        content: const Text('Are you sure you want to delete this wallet?'),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<WalletBloc>().add(WalletEvent.delete(id));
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
    final walletBloc = GetIt.I<WalletBloc>();
    final workpaceBloc = GetIt.I<WorkspaceBloc>();
    final nameController = useTextEditingController(text: wallet?.name);
    final selectedWorkspace = useMemoized(() => ValueNotifier(workspaceId));

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: walletBloc),
        BlocProvider.value(value: workpaceBloc),
      ],
      child: Container(
        padding: const .all(16.0),
        child: Column(
          mainAxisSize: .min,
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
            ValueListenableBuilder<String?>(
              valueListenable: selectedWorkspace,
              builder: (context, value, child) {
                return BlocBuilder<WorkspaceBloc, WorkspaceState>(
                  builder: (context, state) {
                    return DropdownButtonFormField<String>(
                      initialValue: value,
                      onChanged: (value) => selectedWorkspace.value = value,
                      items: state.maybeWhen(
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
                            value: null,
                            child: Text('Loading...'),
                          ),
                        ],
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Workspace',
                        border: OutlineInputBorder(),
                      ),
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 16),
            BlocBuilder<WalletBloc, WalletState>(
              builder: (context, state) {
                return Row(
                  spacing: 8,
                  children: [
                    if (isEditing)
                      SizedBox(
                        height: 48,
                        child: FilledButton.icon(
                          onPressed: () => deleteWallet(context, wallet!.id),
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
                          onPressed: () => save(
                            context,
                            name: nameController.text,
                            workspaceId: selectedWorkspace.value ?? '',
                          ),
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
