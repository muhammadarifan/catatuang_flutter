import 'package:bloc/bloc.dart';
import 'package:catatuang_flutter/blocs/auth/auth_event.dart';
import 'package:catatuang_flutter/blocs/auth/auth_state.dart';
import 'package:catatuang_flutter/repositories/auth_repository.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc(this.authRepository) : super(const AuthState.initial()) {
    on<AuthEvent>((event, emit) async {
      await event.when(
        init: () => _onInit(emit),
        login: (email, password) => _onLogin(email, password, emit),
        register: (email, password, name) =>
            _onRegister(email, password, name, emit),
        authWithGoogle: () => _onAuthWithGoogle(emit),
        logout: () => _onLogout(emit),
      );
    });

    add(const AuthEvent.init());
  }

  Future<void> _onLogin(
    String email,
    String password,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());
    try {
      final user = await authRepository.login(email, password);
      emit(AuthState.authenticated(user));
    } catch (e) {
      emit(AuthState.error(e.toString()));
    }
  }

  Future<void> _onRegister(
    String email,
    String password,
    String name,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());
    try {
      final user = await authRepository.register(email, password, name);
      emit(AuthState.authenticated(user));
    } catch (e) {
      emit(AuthState.error(e.toString()));
    }
  }

  Future<void> _onLogout(Emitter<AuthState> emit) async {
    emit(const AuthState.loading());
    try {
      await authRepository.logout();
      emit(AuthState.unauthenticated());
    } catch (e) {
      emit(AuthState.error(e.toString()));
    }
  }

  Future<void> _onInit(Emitter<AuthState> emit) async {
    try {
      final user = await authRepository.getCurrentUser();
      if (user == null) {
        emit(const AuthState.unauthenticated());
        return;
      }
      emit(AuthState.authenticated(user));
    } catch (e) {
      emit(AuthState.error(e.toString()));
    }
  }

  Future<void> _onAuthWithGoogle(Emitter<AuthState> emit) async {
    try {
      final user = await authRepository.authWithGoogle();
      emit(AuthState.authenticated(user));
    } catch (e) {
      emit(AuthState.error(e.toString()));
    }
  }
}
