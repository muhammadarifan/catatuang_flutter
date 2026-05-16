import 'package:catatuang_flutter/blocs/authenticated_user/authenticated_user_bloc.dart';
import 'package:catatuang_flutter/blocs/authenticated_user/authenticated_user_event.dart';
import 'package:catatuang_flutter/blocs/authenticated_user/authenticated_user_state.dart';
import 'package:catatuang_flutter/models/user/user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_it/get_it.dart';

class UserForm extends HookWidget {
  const UserForm({super.key, this.user});

  final User? user;
  bool get isEditing => user != null;

  void save(BuildContext context, {required String name}) {
    final bloc = context.read<AuthenticatedUserBloc>();
    return bloc.add(AuthenticatedUserEvent.updateName(name: name));
  }

  @override
  Widget build(BuildContext context) {
    final userBloc = GetIt.I<AuthenticatedUserBloc>();
    final nameController = useTextEditingController(text: user?.name);

    return MultiBlocProvider(
      providers: [BlocProvider.value(value: userBloc)],
      child: Container(
        padding: const .all(16.0),
        child: Column(
          mainAxisSize: .min,
          children: [
            Text(
              isEditing ? 'Edit User' : 'Create User',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'User Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            BlocBuilder<AuthenticatedUserBloc, AuthenticatedUserState>(
              builder: (context, state) {
                return SizedBox(
                  height: 48,
                  child: OutlinedButton(
                    onPressed: () => save(context, name: nameController.text),
                    child: Text(isEditing ? 'Update' : 'Create'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
