import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:catatuang_flutter/models/wallet/wallet.dart';

part 'wallet_event.freezed.dart';

@freezed
class WalletEvent with _$WalletEvent {
  const factory WalletEvent.create(Wallet wallet) = _Create;
  const factory WalletEvent.update(String id, Wallet wallet) = _Update;
  const factory WalletEvent.delete(String id) = _Delete;
  const factory WalletEvent.getAll() = _GetAll;
}
