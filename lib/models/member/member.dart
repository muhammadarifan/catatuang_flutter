import 'package:catatuang_flutter/helpers/pocketbase_helper.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'member.freezed.dart';
part 'member.g.dart';

@freezed
abstract class Member with _$Member {
  factory Member({
    required String id,
    required String name,
    required String email,
    bool? emailVisibility,
    bool? verified,
    @JsonKey(name: 'user') required String userId,
    required DateTime created,
    DateTime? updated,
  }) = _Member;

  factory Member.fromJson(Map<String, dynamic> json) => _$MemberFromJson(json);

  factory Member.create({required String name, required String email}) =>
      Member(
        id: PocketBaseHelper.generateId(),
        name: name,
        email: email,
        userId: PocketBaseHelper.getUserId()!,
        created: DateTime.now(),
      );
}
