import 'package:freezed_annotation/freezed_annotation.dart';

part 'wallet_transaction_summary.freezed.dart';
part 'wallet_transaction_summary.g.dart';

@freezed
abstract class WalletTransactionSummary with _$WalletTransactionSummary {
  factory WalletTransactionSummary({
    String? id,
    @JsonKey(name: 'wallet_name') String? walletName,
    @JsonKey(name: 'total_in') int? totalIn,
    @JsonKey(name: 'total_out') int? totalOut,
    int? balance,
    String? workspace,
  }) = _WalletTransactionSummary;

  factory WalletTransactionSummary.fromJson(Map<String, dynamic> json) =>
      _$WalletTransactionSummaryFromJson(json);
}
