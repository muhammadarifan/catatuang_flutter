import 'package:bloc/bloc.dart';
import 'package:catatuang_flutter/blocs/authenticated_user/authenticated_user_event.dart';
import 'package:catatuang_flutter/blocs/authenticated_user/authenticated_user_state.dart';
import 'package:catatuang_flutter/repositories/user_repository.dart';

class AuthenticatedUserBloc
    extends Bloc<AuthenticatedUserEvent, AuthenticatedUserState> {
  final UserRepository userRepository;

  AuthenticatedUserBloc(this.userRepository)
    : super(const AuthenticatedUserState.initial()) {
    on<AuthenticatedUserEvent>((event, emit) async {
      await event.when(
        load: () => _onLoad(emit),
        updateProfilePicture: (filePath) =>
            _onUpdateProfilePicture(filePath, emit),
        updateName: (name) => _onUpdateName(name, emit),
        updateEmail: (email) => _onUpdateEmail(email, emit),
        updatePassword: (newPassword) => _onUpdatePassword(newPassword, emit),
        deleteAccount: () => _onDeleteAccount(emit),
      );
    });
  }

  Future<void> _onUpdateProfilePicture(
    String filePath,
    Emitter<AuthenticatedUserState> emit,
  ) async {
    emit(const AuthenticatedUserState.loading());
    try {
      final user = await userRepository.updateProfilePicture(filePath);
      emit(AuthenticatedUserState.updated(user));
      add(AuthenticatedUserEvent.load());
    } catch (e) {
      emit(AuthenticatedUserState.error(e.toString()));
    }
  }

  Future<void> _onUpdateName(
    String name,
    Emitter<AuthenticatedUserState> emit,
  ) async {
    emit(const AuthenticatedUserState.loading());
    try {
      final user = await userRepository.updateName(name);
      emit(AuthenticatedUserState.updated(user));
      add(AuthenticatedUserEvent.load());
    } catch (e) {
      emit(AuthenticatedUserState.error(e.toString()));
    }
  }

  Future<void> _onUpdateEmail(
    String email,
    Emitter<AuthenticatedUserState> emit,
  ) async {
    emit(const AuthenticatedUserState.loading());
    try {
      final user = await userRepository.updateEmail(email);
      emit(AuthenticatedUserState.updated(user));
      add(AuthenticatedUserEvent.load());
    } catch (e) {
      emit(AuthenticatedUserState.error(e.toString()));
    }
  }

  Future<void> _onUpdatePassword(
    String newPassword,
    Emitter<AuthenticatedUserState> emit,
  ) async {
    emit(const AuthenticatedUserState.loading());
    try {
      await userRepository.updatePassword(newPassword);
      emit(const AuthenticatedUserState.passwordUpdated());
      add(AuthenticatedUserEvent.load());
    } catch (e) {
      emit(AuthenticatedUserState.error(e.toString()));
    }
  }

  Future<void> _onDeleteAccount(Emitter<AuthenticatedUserState> emit) async {
    emit(const AuthenticatedUserState.loading());
    try {
      await userRepository.deleteAccount();
      emit(const AuthenticatedUserState.accountDeleted());
      add(AuthenticatedUserEvent.load());
    } catch (e) {
      emit(AuthenticatedUserState.error(e.toString()));
    }
  }

  Future<void> _onLoad(Emitter<AuthenticatedUserState> emit) async {
    emit(const AuthenticatedUserState.loading());
    try {
      final user = await userRepository.getAuthenticatedUser();
      emit(AuthenticatedUserState.loaded(user));
    } catch (e) {
      emit(AuthenticatedUserState.error(e.toString()));
    }
  }
}
