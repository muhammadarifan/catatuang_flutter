import 'dart:math';

import 'package:get_it/get_it.dart';
import 'package:pocketbase/pocketbase.dart';

class PocketBaseHelper {
  static String generateId() {
    // Panjang: 15 karakter.
    // Karakter: Alfanumerik lowercase (huruf kecil a-z dan angka 0-9).
    // Contoh: ae129px345lqz2r
    final characters = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final random = Random();
    return String.fromCharCodes(
      Iterable.generate(
        15,
        (_) => characters.codeUnitAt(random.nextInt(characters.length)),
      ),
    );
  }

  static Uri getFileUrl({
    required RecordModel record,
    required String fileName,
  }) {
    final pb = GetIt.I<PocketBase>();
    return pb.files.getUrl(record, fileName);
  }

  static String? getUserId() {
    final pb = GetIt.I<PocketBase>();
    return pb.authStore.record?.id;
  }
}
