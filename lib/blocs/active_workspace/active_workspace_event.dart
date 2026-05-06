import 'package:freezed_annotation/freezed_annotation.dart';

part 'active_workspace_event.freezed.dart';

@freezed
class ActiveWorkspaceEvent with _$ActiveWorkspaceEvent {
  const factory ActiveWorkspaceEvent.setActive(String workspaceId) = _SetActive;
  const factory ActiveWorkspaceEvent.getActive() = _GetActive;
  const factory ActiveWorkspaceEvent.clearActive() = _ClearActive;
}
