import 'package:catatuang_flutter/helpers/pocketbase_helper.dart';
import 'package:catatuang_flutter/models/user/user.dart';
import 'package:pocketbase/pocketbase.dart';
import 'package:url_launcher/url_launcher.dart';

class AuthRepository {
  final PocketBase pb;

  AuthRepository(this.pb);

  Future<User?> getCurrentUser() async {
    final user = User.fromJson(pb.authStore.record?.toJson() ?? {});

    return user.copyWith(
      avatar: PocketBaseHelper.getFileUrl(
        record: pb.authStore.record!,
        fileName: user.avatar ?? '',
      ).toString(),
    );
  }

  Future<void> logout() async {
    pb.authStore.clear();
  }

  Future<User> login(String email, String password) async {
    final authData = await pb
        .collection('users')
        .authWithPassword(email, password);

    final user = User.fromJson(authData.record.toJson());

    return user.copyWith(
      avatar: PocketBaseHelper.getFileUrl(
        record: pb.authStore.record!,
        fileName: user.avatar ?? '',
      ).toString(),
    );
  }

  Future<User> register(String email, String password, String name) async {
    final data = {
      'email': email,
      'password': password,
      'passwordConfirm': password,
      'name': name,
    };
    final record = await pb.collection('users').create(body: data);
    // Optionally, auto-login after register
    // await pb.collection('users').authWithPassword(email, password);
    return User.fromJson(record.toJson());
  }

  Future<User> authWithGoogle() async {
    final authData = await pb.collection('users').authWithOAuth2('google', (
      url,
    ) async {
      await launchUrl(url);
    });

    final user = User.fromJson(authData.record.toJson());

    return user.copyWith(
      avatar: PocketBaseHelper.getFileUrl(
        record: pb.authStore.record!,
        fileName: user.avatar ?? '',
      ).toString(),
    );
  }
}
