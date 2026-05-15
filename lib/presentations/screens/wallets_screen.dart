import 'package:awesome_extensions/awesome_extensions.dart';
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
        body: Padding(
          padding: const .symmetric(vertical: 16),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Padding(
                padding: const .only(top: 16, left: 16, right: 16),
                child: Text(
                  'Wallets',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              Padding(
                padding: const .only(left: 16, right: 16),
                child: Text(
                  'Manage your wallets, you can add, edit, and delete them',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: BlocBuilder<WorkspaceBloc, WorkspaceState>(
                  builder: (context, workspaceState) {
                    return BlocBuilder<WalletBloc, WalletState>(
                      builder: (context, state) {
                        return state.when(
                          initial: () =>
                              const Center(child: Text('Initializing...')),
                          loading: () =>
                              const Center(child: CircularProgressIndicator()),
                          success: (wallets) {
                            final filteredWallets =
                                selectedWorkspace.value == null
                                ? wallets
                                : wallets
                                      .where(
                                        (wallet) =>
                                            wallet.workspaceId ==
                                            selectedWorkspace.value,
                                      )
                                      .toList();

                            return ListView.separated(
                              itemCount: filteredWallets.length,
                              itemBuilder: (context, index) {
                                final wallet = filteredWallets[index];
                                final totalIn =
                                    wallet.transactionSummary?.totalIn ?? 0;
                                final totalOut =
                                    wallet.transactionSummary?.totalOut ?? 0;
                                final balance =
                                    wallet.transactionSummary?.balance ?? 0;

                                final formattedTotalIn = RupiahTextFormatter()
                                    .format(totalIn);
                                final formattedTotalOut = RupiahTextFormatter()
                                    .format(totalOut);
                                final formattedBalance = RupiahTextFormatter()
                                    .format(balance);

                                return InkWell(
                                  onTap: () => showWalletForm(
                                    context,
                                    isBottomSheetOpen,
                                    wallet: wallet,
                                    workspaceId: wallet.workspaceId,
                                  ),
                                  child: Container(
                                    padding: const .all(16),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: .start,
                                            children: [
                                              Text(
                                                wallet.name,
                                                style:
                                                    context.textTheme.bodyLarge,
                                              ),
                                              Row(
                                                mainAxisSize: .min,
                                                spacing: 2,
                                                children: [
                                                  const Icon(
                                                    Icons.arrow_upward,
                                                    color: Colors.green,
                                                    size: 16,
                                                  ),
                                                  Text(
                                                    formattedTotalIn,
                                                    style: context
                                                        .textTheme
                                                        .bodySmall,
                                                  ),
                                                  const SizedBox(width: 4),
                                                  const Icon(
                                                    Icons.arrow_downward,
                                                    color: Colors.red,
                                                    size: 16,
                                                  ),
                                                  Text(
                                                    formattedTotalOut,
                                                    style: context
                                                        .textTheme
                                                        .bodySmall,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        Text(formattedBalance),
                                      ],
                                    ),
                                  ),
                                );
                              },
                              separatorBuilder:
                                  (BuildContext context, int index) {
                                    return Container(
                                      height: 1,
                                      color: Colors.grey[300],
                                    );
                                  },
                            );
                          },
                          error: (message) =>
                              Center(child: Text('Error: $message')),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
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
