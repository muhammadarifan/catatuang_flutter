import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
abstract class User with _$User {
  factory User({
    required String id,
    String? email,
    required bool emailVisibility,
    required bool verified,
    required String name,
    String? avatar,
    required DateTime created,
    DateTime? updated,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
