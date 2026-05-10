import 'package:catatuang_flutter/forms/wallet_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_bloc.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_event.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_state.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_bloc.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_event.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_state.dart';
import 'package:catatuang_flutter/models/wallet/wallet.dart';
import 'package:catatuang_flutter/models/workspace/workspace.dart';
import 'package:catatuang_flutter/services/service_locator.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

class WalletsScreen extends HookWidget {
  const WalletsScreen({super.key});

  void showWalletForm(
    BuildContext context,
    ValueNotifier<bool> isBottomSheetOpen, {
    Wallet? wallet,
    Workspace? workspace,
  }) {
    final controller = showBottomSheet(
      context: context,
      enableDrag: true,
      builder: (context) => WalletForm(wallet: wallet, workspace: workspace),
    );

    isBottomSheetOpen.value = true;

    controller.closed.then((_) {
      isBottomSheetOpen.value = false;
    });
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
    final isBottomSheetOpen = useState(false);
    final selectedWorkspace = useState<String?>(null);
    final selectedWorkspaceObj = useState<Workspace?>(null);

    final walletBloc = useMemoized(() => ServiceLocator.getIt<WalletBloc>());
    final workspaceBloc = useMemoized(() => ServiceLocator.getIt<WorkspaceBloc>());

    useEffect(() {
      walletBloc.add(WalletEvent.getAll());
      workspaceBloc.add(WorkspaceEvent.getAll());
      return null;
    }, []);

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: walletBloc),
        BlocProvider.value(value: workspaceBloc),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Wallets'),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: BlocBuilder<WorkspaceBloc, WorkspaceState>(
                builder: (context, state) {
                  final List<DropdownMenuItem<String>> dropdownItems = state.maybeWhen(
                    success: (workspaces) => [
                      const DropdownMenuItem<String>(
                        value: null,
                        child: Text('All Workspaces'),
                      ),
                      ...workspaces.map(
                        (workspace) => DropdownMenuItem<String>(
                          value: workspace.id,
                          child: Text(workspace.name),
                        ),
                      ),
                    ],
                    orElse: () => [
                      const DropdownMenuItem<String>(
                        value: null,
                        child: Text('Loading...'),
                      ),
                    ],
                  );

                  return DropdownButtonFormField<String>(
                    initialValue: selectedWorkspace.value,
                    onChanged: (value) {
                      selectedWorkspace.value = value;
                    },
                    items: dropdownItems,
                    decoration: const InputDecoration(
                      labelText: 'Filter by Workspace',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        body: BlocBuilder<WorkspaceBloc, WorkspaceState>(
          builder: (context, workspaceState) {
            selectedWorkspaceObj.value = workspaceState.maybeWhen(
              success: (workspaces) => workspaces.where((w) => w.id == selectedWorkspace.value).firstOrNull,
              orElse: () => null,
            );
            return BlocBuilder<WalletBloc, WalletState>(
              builder: (context, state) {
                return state.when(
                  initial: () => const Center(child: Text('Initializing...')),
                  loading: () => const Center(child: CircularProgressIndicator()),
                  success: (wallets) {
                    final filteredWallets = selectedWorkspace.value == null
                        ? wallets
                        : wallets.where((wallet) => wallet.workspaceId == selectedWorkspace.value).toList();
                    return ListView.builder(
                      itemCount: filteredWallets.length,
                      itemBuilder: (context, index) {
                        final wallet = filteredWallets[index];
                        final totalIn = wallet.transactionSummary?.totalIn ?? 0;
                        final totalOut = wallet.transactionSummary?.totalOut ?? 0;
                        final balance = wallet.transactionSummary?.balance ?? 0;
                        return ListTile(
                          dense: true,
                          title: Text(wallet.name),
                          subtitle: Text(
                            'Total In : $totalIn\nTotal Out : $totalOut\nBalance : $balance',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit),
                                onPressed: () => showWalletForm(
                                  context,
                                  isBottomSheetOpen,
                                  wallet: wallet,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete),
                                onPressed: () => deleteWallet(context, wallet.id),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                  error: (message) => Center(child: Text('Error: $message')),
                );
              },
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
                  showWalletForm(context, isBottomSheetOpen, workspace: selectedWorkspaceObj.value);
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
