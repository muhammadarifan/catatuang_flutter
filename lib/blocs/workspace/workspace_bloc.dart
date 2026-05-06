import 'package:bloc/bloc.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_event.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_state.dart';
import 'package:catatuang_flutter/models/workspace/workspace.dart';
import 'package:catatuang_flutter/repositories/workspace_repository.dart';

class WorkspaceBloc extends Bloc<WorkspaceEvent, WorkspaceState> {
  final WorkspaceRepository workspaceRepository;

  WorkspaceBloc(this.workspaceRepository)
    : super(const WorkspaceState.initial()) {
    on<WorkspaceEvent>((event, emit) async {
      await event.when(
        create: (workspace) => _onCreate(workspace, emit),
        update: (id, workspace) => _onUpdate(id, workspace, emit),
        delete: (id) => _onDelete(id, emit),
        getAll: () => _onGetAll(emit),
      );
    });
  }

  Future<void> _onCreate(
    Workspace workspace,
    Emitter<WorkspaceState> emit,
  ) async {
    emit(const WorkspaceState.loading());
    try {
      await workspaceRepository.create(workspace);
      final workspaces = await workspaceRepository.getAll();
      emit(WorkspaceState.success(workspaces));
    } catch (e) {
      emit(WorkspaceState.error(e.toString()));
    }
  }

  Future<void> _onUpdate(
    String id,
    Workspace workspace,
    Emitter<WorkspaceState> emit,
  ) async {
    emit(const WorkspaceState.loading());
    try {
      await workspaceRepository.update(id, workspace);
      final workspaces = await workspaceRepository.getAll();
      emit(WorkspaceState.success(workspaces));
    } catch (e) {
      emit(WorkspaceState.error(e.toString()));
    }
  }

  Future<void> _onDelete(String id, Emitter<WorkspaceState> emit) async {
    emit(const WorkspaceState.loading());
    try {
      await workspaceRepository.delete(id);
      final workspaces = await workspaceRepository.getAll();
      emit(WorkspaceState.success(workspaces));
    } catch (e) {
      emit(WorkspaceState.error(e.toString()));
    }
  }

  Future<void> _onGetAll(Emitter<WorkspaceState> emit) async {
    emit(const WorkspaceState.loading());
    try {
      final workspaces = await workspaceRepository.getAll();
      emit(WorkspaceState.success(workspaces));
    } catch (e) {
      emit(WorkspaceState.error(e.toString()));
    }
  }
}
