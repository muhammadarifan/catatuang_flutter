import 'package:catatuang_flutter/models/user/user.dart';
import 'package:pocketbase/pocketbase.dart';

class AuthRepository {
  final PocketBase pb;

  AuthRepository(this.pb);

  Future<User?> getCurrentUser() async {
    return User.fromJson(pb.authStore.record?.toJson() ?? {});
  }

  Future<void> logout() async {
    pb.authStore.clear();
  }

  Future<User> login(String email, String password) async {
    final authData = await pb
        .collection('users')
        .authWithPassword(email, password);

    return User.fromJson(authData.record.toJson());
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
}
