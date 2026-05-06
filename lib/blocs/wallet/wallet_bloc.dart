import 'package:bloc/bloc.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_event.dart';
import 'package:catatuang_flutter/blocs/wallet/wallet_state.dart';
import 'package:catatuang_flutter/models/wallet/wallet.dart';
import 'package:catatuang_flutter/repositories/wallet_repository.dart';

class WalletBloc extends Bloc<WalletEvent, WalletState> {
  final WalletRepository walletRepository;

  WalletBloc(this.walletRepository) : super(const WalletState.initial()) {
    on<WalletEvent>((event, emit) async {
      await event.when(
        create: (wallet) => _onCreate(wallet, emit),
        update: (id, wallet) => _onUpdate(id, wallet, emit),
        delete: (id) => _onDelete(id, emit),
        getAll: () => _onGetAll(emit),
      );
    });
  }

  Future<void> _onCreate(Wallet wallet, Emitter<WalletState> emit) async {
    emit(const WalletState.loading());
    try {
      await walletRepository.create(wallet);
      final wallets = await walletRepository.getAll();
      emit(WalletState.success(wallets));
    } catch (e) {
      emit(WalletState.error(e.toString()));
    }
  }

  Future<void> _onUpdate(
    String id,
    Wallet wallet,
    Emitter<WalletState> emit,
  ) async {
    emit(const WalletState.loading());
    try {
      await walletRepository.update(id, wallet);
      final wallets = await walletRepository.getAll();
      emit(WalletState.success(wallets));
    } catch (e) {
      emit(WalletState.error(e.toString()));
    }
  }

  Future<void> _onDelete(String id, Emitter<WalletState> emit) async {
    emit(const WalletState.loading());
    try {
      await walletRepository.delete(id);
      final wallets = await walletRepository.getAll();
      emit(WalletState.success(wallets));
    } catch (e) {
      emit(WalletState.error(e.toString()));
    }
  }

  Future<void> _onGetAll(Emitter<WalletState> emit) async {
    emit(const WalletState.loading());
    try {
      final wallets = await walletRepository.getAll();
      emit(WalletState.success(wallets));
    } catch (e) {
      emit(WalletState.error(e.toString()));
    }
  }
}
