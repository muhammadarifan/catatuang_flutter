import 'package:catatuang_flutter/helpers/pocketbase_helper.dart';
import 'package:catatuang_flutter/models/user/user.dart';
import 'package:http/http.dart' show MultipartFile;
import 'package:pocketbase/pocketbase.dart';

class UserRepository {
  final PocketBase pb;

  UserRepository(this.pb);

  Future<User> getAuthenticatedUser() async {
    final userId = pb.authStore.record!.id;
    final record = await pb.collection('users').getOne(userId);

    final user = User.fromJson(record.toJson());

    return user.copyWith(
      avatar: PocketBaseHelper.getFileUrl(
        record: pb.authStore.record!,
        fileName: user.avatar ?? '',
      ).toString(),
    );
  }

  /// Update user profile picture
  Future<User> updateProfilePicture(String filePath) async {
    final userId = pb.authStore.record!.id;
    final file = await MultipartFile.fromPath('avatar', filePath);

    final record = await pb.collection('users').update(userId, files: [file]);

    return User.fromJson(record.toJson()).copyWith(
      avatar: PocketBaseHelper.getFileUrl(
        record: record,
        fileName: record.getStringValue('avatar'),
      ).toString(),
    );
  }

  /// Update user name
  Future<User> updateName(String name) async {
    final userId = pb.authStore.record!.id;
    final record = await pb
        .collection('users')
        .update(userId, body: {'name': name});

    return User.fromJson(record.toJson()).copyWith(
      avatar: PocketBaseHelper.getFileUrl(
        record: record,
        fileName: record.getStringValue('avatar'),
      ).toString(),
    );
  }

  /// Update user email
  Future<User> updateEmail(String email) async {
    final userId = pb.authStore.record!.id;
    final record = await pb
        .collection('users')
        .update(userId, body: {'email': email});

    return User.fromJson(record.toJson()).copyWith(
      avatar: PocketBaseHelper.getFileUrl(
        record: record,
        fileName: record.getStringValue('avatar'),
      ).toString(),
    );
  }

  /// Update user password
  Future<void> updatePassword(String newPassword) async {
    final userId = pb.authStore.record!.id;
    await pb
        .collection('users')
        .update(
          userId,
          body: {'password': newPassword, 'passwordConfirm': newPassword},
        );
  }

  /// Delete user account
  Future<void> deleteAccount() async {
    final userId = pb.authStore.record!.id;
    await pb.collection('users').delete(userId);
    pb.authStore.clear();
  }
}
