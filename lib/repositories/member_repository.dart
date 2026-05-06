import 'package:pocketbase/pocketbase.dart';
import 'package:catatuang_flutter/models/member/member.dart';

class MemberRepository {
  final PocketBase pb;

  MemberRepository(this.pb);

  Future<Member> create(
    Member member, {
    required String password,
    required String passwordConfirm,
  }) async {
    final data = member.copyWith(emailVisibility: true).toJson()
      ..addAll({'password': password, 'passwordConfirm': passwordConfirm});
    final record = await pb.collection('members').create(body: data);
    return Member.fromJson(record.toJson());
  }

  Future<Member> update(String id, Member member) async {
    final data = member.toJson();
    final record = await pb.collection('members').update(id, body: data);
    return Member.fromJson(record.toJson());
  }

  Future<void> delete(String id) async {
    await pb.collection('members').delete(id);
  }

  Future<List<Member>> getAll() async {
    final records = await pb.collection('members').getFullList();
    return records.map((r) => Member.fromJson(r.toJson())).toList();
  }
}
