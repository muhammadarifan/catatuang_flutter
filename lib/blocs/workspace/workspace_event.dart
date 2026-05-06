import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:catatuang_flutter/models/workspace/workspace.dart';

part 'workspace_event.freezed.dart';

@freezed
class WorkspaceEvent with _$WorkspaceEvent {
  const factory WorkspaceEvent.create(Workspace workspace) = _Create;
  const factory WorkspaceEvent.update(String id, Workspace workspace) = _Update;
  const factory WorkspaceEvent.delete(String id) = _Delete;
  const factory WorkspaceEvent.getAll() = _GetAll;
}
