import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:catatuang_flutter/models/member/member.dart';

part 'member_event.freezed.dart';

@freezed
class MemberEvent with _$MemberEvent {
  const factory MemberEvent.create({
    required Member member,
    required String password,
    required String passwordConfirm,
  }) = _Create;
  const factory MemberEvent.update(String id, {required Member member}) =
      _Update;
  const factory MemberEvent.delete(String id) = _Delete;
  const factory MemberEvent.getAll() = _GetAll;
}
