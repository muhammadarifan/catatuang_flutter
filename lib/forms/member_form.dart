import 'package:catatuang_flutter/blocs/member/member_bloc.dart';
import 'package:catatuang_flutter/blocs/member/member_event.dart';
import 'package:catatuang_flutter/blocs/member/member_state.dart';
import 'package:catatuang_flutter/models/member/member.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_it/get_it.dart';

class MemberForm extends HookWidget {
  const MemberForm({super.key, this.member});

  final Member? member;
  bool get isEditing => member != null;

  void save(
    BuildContext context, {
    required String name,
    required String email,
    required String password,
    required String passwordConfirm,
  }) {
    final bloc = context.read<MemberBloc>();
    if (isEditing) {
      return bloc.add(
        MemberEvent.update(
          member!.id,
          member: member!.copyWith(name: name, email: email),
        ),
      );
    } else {
      bloc.add(
        MemberEvent.create(
          member: Member.create(name: name, email: email),
          password: password,
          passwordConfirm: passwordConfirm,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final nameController = useTextEditingController(text: member?.name);
    final emailController = useTextEditingController(text: member?.email);
    final passwordController = useTextEditingController();
    final passwordConfirmController = useTextEditingController();

    return MultiBlocProvider(
      providers: [BlocProvider.value(value: GetIt.I<MemberBloc>())],
      child: Container(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: .min,
          spacing: 16,
          children: [
            Text(
              isEditing ? 'Edit Member' : 'Create Member',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
            ),
            TextFormField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            if (!isEditing) ...[
              TextFormField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
              ),
              TextFormField(
                controller: passwordConfirmController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Confirm Password',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
            BlocBuilder<MemberBloc, MemberState>(
              builder: (context, state) {
                return ElevatedButton(
                  onPressed: () {
                    final name = nameController.text;
                    final email = emailController.text;
                    if (name.isEmpty || email.isEmpty) return;
                    save(
                      context,
                      name: name,
                      email: email,
                      password: passwordController.text,
                      passwordConfirm: passwordConfirmController.text,
                    );
                  },
                  child: Text(isEditing ? 'Update' : 'Create'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
