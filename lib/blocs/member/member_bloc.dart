import 'package:bloc/bloc.dart';
import 'package:catatuang_flutter/blocs/member/member_event.dart';
import 'package:catatuang_flutter/blocs/member/member_state.dart';
import 'package:catatuang_flutter/models/member/member.dart';
import 'package:catatuang_flutter/repositories/member_repository.dart';

class MemberBloc extends Bloc<MemberEvent, MemberState> {
  final MemberRepository memberRepository;

  MemberBloc(this.memberRepository) : super(const MemberState.initial()) {
    on<MemberEvent>((event, emit) async {
      await event.when(
        create: (member, password, passwordConfirm) => _onCreate(
          emit,
          member: member,
          password: password,
          passwordConfirm: passwordConfirm,
        ),
        update: (id, member) => _onUpdate(id, member, emit),
        delete: (id) => _onDelete(id, emit),
        getAll: () => _onGetAll(emit),
      );
    });
  }

  Future<void> _onCreate(
    Emitter<MemberState> emit, {
    required Member member,
    required String password,
    required String passwordConfirm,
  }) async {
    emit(const MemberState.loading());
    try {
      await memberRepository.create(
        member,
        password: password,
        passwordConfirm: passwordConfirm,
      );
      final members = await memberRepository.getAll();
      emit(MemberState.success(members));
    } catch (e) {
      emit(MemberState.error(e.toString()));
    }
  }

  Future<void> _onUpdate(
    String id,
    Member member,
    Emitter<MemberState> emit,
  ) async {
    emit(const MemberState.loading());
    try {
      await memberRepository.update(id, member);
      final members = await memberRepository.getAll();
      emit(MemberState.success(members));
    } catch (e) {
      emit(MemberState.error(e.toString()));
    }
  }

  Future<void> _onDelete(String id, Emitter<MemberState> emit) async {
    emit(const MemberState.loading());
    try {
      await memberRepository.delete(id);
      final members = await memberRepository.getAll();
      emit(MemberState.success(members));
    } catch (e) {
      emit(MemberState.error(e.toString()));
    }
  }

  Future<void> _onGetAll(Emitter<MemberState> emit) async {
    emit(const MemberState.loading());
    try {
      final members = await memberRepository.getAll();
      emit(MemberState.success(members));
    } catch (e, s) {
      print(s);
      emit(MemberState.error(e.toString()));
    }
  }
}
