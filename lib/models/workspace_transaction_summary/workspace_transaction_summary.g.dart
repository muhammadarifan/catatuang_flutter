// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workspace_transaction_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WorkspaceTransactionSummary _$WorkspaceTransactionSummaryFromJson(
  Map<String, dynamic> json,
) => _WorkspaceTransactionSummary(
  id: json['id'] as String?,
  workspaceName: json['workspace_name'] as String?,
  totalBalance: (json['total_balance'] as num?)?.toInt(),
);

Map<String, dynamic> _$WorkspaceTransactionSummaryToJson(
  _WorkspaceTransactionSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'workspace_name': instance.workspaceName,
  'total_balance': instance.totalBalance,
};
