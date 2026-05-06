// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_transaction_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WalletTransactionSummary _$WalletTransactionSummaryFromJson(
  Map<String, dynamic> json,
) => _WalletTransactionSummary(
  id: json['id'] as String?,
  walletName: json['wallet_name'] as String?,
  totalIn: (json['total_in'] as num?)?.toInt(),
  totalOut: (json['total_out'] as num?)?.toInt(),
  balance: (json['balance'] as num?)?.toInt(),
  workspace: json['workspace'] as String?,
);

Map<String, dynamic> _$WalletTransactionSummaryToJson(
  _WalletTransactionSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'wallet_name': instance.walletName,
  'total_in': instance.totalIn,
  'total_out': instance.totalOut,
  'balance': instance.balance,
  'workspace': instance.workspace,
};
