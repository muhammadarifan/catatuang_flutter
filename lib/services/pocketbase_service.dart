import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:pocketbase/pocketbase.dart';

class PocketBaseService {
  late final PocketBase pb;
  final String _devPocketBaseUrl = 'http://127.0.0.1:8090/';
  final String _prodPocketBaseUrl = 'https://catatuang-pb.arifslab.web.id/';

  String get pocketBaseUrl =>
      kDebugMode ? _devPocketBaseUrl : _prodPocketBaseUrl;

  Future<void> init() async {
    final storage = FlutterSecureStorage();
    final store = AsyncAuthStore(
      save: (String data) async => storage.write(key: 'pb_auth', value: data),
      initial: await storage.read(key: 'pb_auth'),
    );
    pb = PocketBase(pocketBaseUrl, authStore: store);
  }
}
