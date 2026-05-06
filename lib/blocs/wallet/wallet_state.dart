import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:catatuang_flutter/models/wallet/wallet.dart';

part 'wallet_state.freezed.dart';

@freezed
class WalletState with _$WalletState {
  const factory WalletState.initial() = _Initial;
  const factory WalletState.loading() = _Loading;
  const factory WalletState.success(List<Wallet> wallets) = _Success;
  const factory WalletState.error(String message) = _Error;
}
