import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:catatuang_flutter/models/workspace/workspace.dart';

part 'workspace_state.freezed.dart';

@freezed
class WorkspaceState with _$WorkspaceState {
  const factory WorkspaceState.initial() = _Initial;
  const factory WorkspaceState.loading() = _Loading;
  const factory WorkspaceState.success(List<Workspace> workspaces) = _Success;
  const factory WorkspaceState.error(String message) = _Error;
}
