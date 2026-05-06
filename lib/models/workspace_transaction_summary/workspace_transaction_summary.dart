import 'package:freezed_annotation/freezed_annotation.dart';

part 'workspace_transaction_summary.freezed.dart';
part 'workspace_transaction_summary.g.dart';

@freezed
abstract class WorkspaceTransactionSummary with _$WorkspaceTransactionSummary {
  factory WorkspaceTransactionSummary({
    String? id,
    @JsonKey(name: 'workspace_name') String? workspaceName,
    @JsonKey(name: 'total_balance') int? totalBalance,
  }) = _WorkspaceTransactionSummary;

  factory WorkspaceTransactionSummary.fromJson(Map<String, dynamic> json) =>
      _$WorkspaceTransactionSummaryFromJson(json);
}
