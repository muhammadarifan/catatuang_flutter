import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:catatuang_flutter/models/member/member.dart';

part 'member_state.freezed.dart';

@freezed
class MemberState with _$MemberState {
  const factory MemberState.initial() = _Initial;
  const factory MemberState.loading() = _Loading;
  const factory MemberState.success(List<Member> members) = _Success;
  const factory MemberState.error(String message) = _Error;
}
