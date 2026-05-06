// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Transaction _$TransactionFromJson(Map<String, dynamic> json) => _Transaction(
  id: json['id'] as String,
  walletId: json['wallet'] as String,
  workspaceId: json['workspace'] as String,
  amount: (json['amount'] as num).toInt(),
  type: json['type'] as String,
  note: json['note'] as String,
  created: DateTime.parse(json['created'] as String),
  updated: json['updated'] == null
      ? null
      : DateTime.parse(json['updated'] as String),
);

Map<String, dynamic> _$TransactionToJson(_Transaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'wallet': instance.walletId,
      'workspace': instance.workspaceId,
      'amount': instance.amount,
      'type': instance.type,
      'note': instance.note,
      'created': instance.created.toIso8601String(),
      'updated': instance.updated?.toIso8601String(),
    };
