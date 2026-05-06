import 'package:freezed_annotation/freezed_annotation.dart';

part 'active_workspace_state.freezed.dart';

@freezed
class ActiveWorkspaceState with _$ActiveWorkspaceState {
  const factory ActiveWorkspaceState.initial() = _Initial;
  const factory ActiveWorkspaceState.loading() = _Loading;
  const factory ActiveWorkspaceState.success(String? workspaceId) = _Success;
  const factory ActiveWorkspaceState.error(String message) = _Error;
}
