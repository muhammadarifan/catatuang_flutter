import 'package:catatuang_flutter/formatters/rupiah_text_formatter.dart';
import 'package:catatuang_flutter/presentations/forms/wallet_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_bloc.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_event.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_state.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_bloc.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_event.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_state.dart';
import 'package:catatuang_flutter/models/wallet/wallet.dart';
import 'package:catatuang_flutter/services/service_locator.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class WalletsScreen extends HookWidget {
  const WalletsScreen({super.key});

  void showWalletForm(
    BuildContext context,
    ValueNotifier<bool> isBottomSheetOpen, {
    Wallet? wallet,
    String? workspaceId,
  }) {
    final controller = showBottomSheet(
      context: context,
      enableDrag: true,
      builder: (context) =>
          WalletForm(wallet: wallet, workspaceId: workspaceId),
    );

    isBottomSheetOpen.value = true;

    controller.closed.then((_) {
      isBottomSheetOpen.value = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isBottomSheetOpen = useState(false);
    final selectedWorkspace = useState<String?>(null);

    final walletBloc = useMemoized(() => ServiceLocator.getIt<WalletBloc>());
    final workspaceBloc = useMemoized(
      () => ServiceLocator.getIt<WorkspaceBloc>(),
    );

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
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: BlocBuilder<WorkspaceBloc, WorkspaceState>(
                builder: (context, state) {
                  final List<DropdownMenuItem<String>> dropdownItems = state
                      .maybeWhen(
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
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        body: BlocBuilder<WorkspaceBloc, WorkspaceState>(
          builder: (context, workspaceState) {
            return BlocBuilder<WalletBloc, WalletState>(
              builder: (context, state) {
                return state.when(
                  initial: () => const Center(child: Text('Initializing...')),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  success: (wallets) {
                    final filteredWallets = selectedWorkspace.value == null
                        ? wallets
                        : wallets
                              .where(
                                (wallet) =>
                                    wallet.workspaceId ==
                                    selectedWorkspace.value,
                              )
                              .toList();
                    return ListView.builder(
                      itemCount: filteredWallets.length,
                      itemBuilder: (context, index) {
                        final wallet = filteredWallets[index];
                        final totalIn = wallet.transactionSummary?.totalIn ?? 0;
                        final totalOut =
                            wallet.transactionSummary?.totalOut ?? 0;
                        final balance = wallet.transactionSummary?.balance ?? 0;

                        final formattedTotalIn = RupiahTextFormatter().format(
                          totalIn,
                        );
                        final formattedTotalOut = RupiahTextFormatter().format(
                          totalOut,
                        );
                        final formattedBalance = RupiahTextFormatter().format(
                          balance,
                        );

                        return Card(
                          clipBehavior: .antiAlias,
                          child: ListTile(
                            title: Text(wallet.name),
                            subtitle: Row(
                              mainAxisSize: MainAxisSize.min,
                              spacing: 4,
                              children: [
                                Container(
                                  padding: const .symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    formattedTotalIn,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const .symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    formattedTotalOut,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            trailing: Row(
                              mainAxisSize: .min,
                              children: [
                                Text(formattedBalance),
                                if (balance < 0)
                                  const Icon(
                                    Icons.arrow_downward,
                                    color: Colors.red,
                                    size: 16,
                                  ),
                                if (balance > 0)
                                  const Icon(
                                    Icons.arrow_upward,
                                    color: Colors.green,
                                    size: 16,
                                  ),
                              ],
                            ),
                            onTap: () => showWalletForm(
                              context,
                              isBottomSheetOpen,
                              wallet: wallet,
                              workspaceId: wallet.workspaceId,
                            ),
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
            return FloatingActionButton(
              onPressed: () {
                if (isBottomSheetOpen.value) {
                  context.pop();
                } else {
                  showWalletForm(
                    context,
                    isBottomSheetOpen,
                    workspaceId: selectedWorkspace.value,
                  );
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
