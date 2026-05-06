import 'package:pocketbase/pocketbase.dart';

class AuthRepository {
  final PocketBase pb;

  AuthRepository(this.pb);

  Future<RecordModel> login(String email, String password) async {
    final authData = await pb
        .collection('users')
        .authWithPassword(email, password);
    return authData.record;
  }

  Future<RecordModel> register(
    String email,
    String password,
    String name,
  ) async {
    final data = {
      'email': email,
      'password': password,
      'passwordConfirm': password,
      'name': name,
    };
    final record = await pb.collection('users').create(body: data);
    // Optionally, auto-login after register
    // await pb.collection('users').authWithPassword(email, password);
    return record;
  }
}
