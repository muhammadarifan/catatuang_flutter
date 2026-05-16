import 'package:freezed_annotation/freezed_annotation.dart';

part 'authenticated_user_event.freezed.dart';

@freezed
class AuthenticatedUserEvent with _$AuthenticatedUserEvent {
  const factory AuthenticatedUserEvent.load() = _Load;
  const factory AuthenticatedUserEvent.updateProfilePicture({
    required String filePath,
  }) = _UpdateProfilePicture;
  const factory AuthenticatedUserEvent.updateName({required String name}) =
      _UpdateName;
  const factory AuthenticatedUserEvent.updateEmail({required String email}) =
      _UpdateEmail;
  const factory AuthenticatedUserEvent.updatePassword({
    required String newPassword,
  }) = _UpdatePassword;
  const factory AuthenticatedUserEvent.deleteAccount() = _DeleteAccount;
}
