import 'package:catatuang_flutter/forms/wallet_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_bloc.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_event.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_state.dart';
import 'package:catatuang_flutter/models/wallet/wallet.dart';
import 'package:catatuang_flutter/services/service_locator.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

class WalletsScreen extends HookWidget {
  const WalletsScreen({super.key});

  void showWalletForm(
    BuildContext context,
    ValueNotifier<bool> isBottomSheetOpen, {
    Wallet? wallet,
  }) {
    final controller = showBottomSheet(
      context: context,
      enableDrag: true,
      builder: (context) => WalletForm(wallet: wallet),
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

    final walletBloc = useMemoized(() => ServiceLocator.getIt<WalletBloc>());

    useEffect(() {
      walletBloc.add(WalletEvent.getAll());
      return null;
    }, []);

    return BlocProvider.value(
      value: walletBloc,
      child: BlocListener<WalletBloc, WalletState>(
        listener: (context, state) {
          // Close bottom sheet on success
          // state.whenOrNull(
          //   success: (_) => (context.canPop()) ? context.pop() : null,
          // );
        },
        child: Scaffold(
          appBar: AppBar(title: const Text('Wallets')),
          body: BlocBuilder<WalletBloc, WalletState>(
            builder: (context, state) {
              return state.when(
                initial: () => const Center(child: Text('Initializing...')),
                loading: () => const Center(child: CircularProgressIndicator()),
                success: (wallets) => ListView.builder(
                  itemCount: wallets.length,
                  itemBuilder: (context, index) {
                    final wallet = wallets[index];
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
                ),
                error: (message) => Center(child: Text('Error: $message')),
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
                    showWalletForm(context, isBottomSheetOpen);
                  }
                },
                child: Icon(isBottomSheetOpen.value ? Icons.close : Icons.add),
              );
            },
          ),
        ),
      ),
    );
  }
}
