import 'package:catatuang_flutter/helpers/pocketbase_helper.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'wallet.freezed.dart';
part 'wallet.g.dart';

@freezed
abstract class Wallet with _$Wallet {
  factory Wallet({
    required String id,
    required String name,
    @JsonKey(name: 'workspace') required String workspaceId,
    required DateTime created,
    DateTime? updated,
  }) = _Wallet;

  factory Wallet.fromJson(Map<String, dynamic> json) => _$WalletFromJson(json);

  factory Wallet.create({required String name}) => Wallet(
    id: PocketBaseHelper.generateId(),
    name: name,
    workspaceId: '',
    created: DateTime.now(),
    updated: DateTime.now(),
  );
}
