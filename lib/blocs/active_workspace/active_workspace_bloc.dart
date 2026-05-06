import 'package:bloc/bloc.dart';
import 'package:catatuang_flutter/constant.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:catatuang_flutter/blocs/active_workspace/active_workspace_event.dart';
import 'package:catatuang_flutter/blocs/active_workspace/active_workspace_state.dart';

class ActiveWorkspaceBloc
    extends Bloc<ActiveWorkspaceEvent, ActiveWorkspaceState> {
  final FlutterSecureStorage _secureStorage;
  static const String _activeWorkspaceKey = Constant.activeWorkspaceId;

  ActiveWorkspaceBloc(this._secureStorage)
    : super(const ActiveWorkspaceState.initial()) {
    on<ActiveWorkspaceEvent>((event, emit) async {
      await event.when(
        setActive: (workspaceId) => _onSetActive(workspaceId, emit),
        getActive: () => _onGetActive(emit),
        clearActive: () => _onClearActive(emit),
      );
    });
  }

  Future<void> _onSetActive(
    String workspaceId,
    Emitter<ActiveWorkspaceState> emit,
  ) async {
    emit(const ActiveWorkspaceState.loading());
    try {
      await _secureStorage.write(key: _activeWorkspaceKey, value: workspaceId);
      emit(ActiveWorkspaceState.success(workspaceId));
    } catch (e) {
      emit(ActiveWorkspaceState.error(e.toString()));
    }
  }

  Future<void> _onGetActive(Emitter<ActiveWorkspaceState> emit) async {
    emit(const ActiveWorkspaceState.loading());
    try {
      final workspaceId = await _secureStorage.read(key: _activeWorkspaceKey);
      emit(ActiveWorkspaceState.success(workspaceId));
    } catch (e) {
      emit(ActiveWorkspaceState.error(e.toString()));
    }
  }

  Future<void> _onClearActive(Emitter<ActiveWorkspaceState> emit) async {
    emit(const ActiveWorkspaceState.loading());
    try {
      await _secureStorage.delete(key: _activeWorkspaceKey);
      emit(const ActiveWorkspaceState.success(null));
    } catch (e) {
      emit(ActiveWorkspaceState.error(e.toString()));
    }
  }
}
