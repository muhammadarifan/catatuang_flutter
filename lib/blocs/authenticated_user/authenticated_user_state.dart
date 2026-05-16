import 'package:catatuang_flutter/models/user/user.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'authenticated_user_state.freezed.dart';

@freezed
class AuthenticatedUserState with _$AuthenticatedUserState {
  const factory AuthenticatedUserState.initial() = _Initial;
  const factory AuthenticatedUserState.loading() = _Loading;
  const factory AuthenticatedUserState.loaded(User user) = _Loaded;
  const factory AuthenticatedUserState.updated(User user) = _Updated;
  const factory AuthenticatedUserState.passwordUpdated() = _PasswordUpdated;
  const factory AuthenticatedUserState.accountDeleted() = _AccountDeleted;
  const factory AuthenticatedUserState.error(String message) = _Error;
}
