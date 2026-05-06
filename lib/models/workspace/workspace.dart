import 'package:catatuang_flutter/helpers/pocketbase_helper.dart';
import 'package:catatuang_flutter/models/workspace_transaction_summary/workspace_transaction_summary.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'workspace.freezed.dart';
part 'workspace.g.dart';

@freezed
abstract class Workspace with _$Workspace {
  factory Workspace({
    required String id,
    required String name,
    @JsonKey(name: 'user') required String userId,
    required DateTime created,
    DateTime? updated,

    @JsonKey(includeFromJson: false, includeToJson: false)
    WorkspaceTransactionSummary? transactionSummary,
  }) = _Workspace;

  factory Workspace.fromJson(Map<String, dynamic> json) =>
      _$WorkspaceFromJson(json);

  factory Workspace.create({required String name}) => Workspace(
    id: PocketBaseHelper.generateId(),
    name: name,
    userId: PocketBaseHelper.getUserId()!,
    created: DateTime.now(),
    updated: DateTime.now(),
  );
}
