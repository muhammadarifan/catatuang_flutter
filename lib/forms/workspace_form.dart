import 'package:catatuang_flutter/blocs/workspace/workspace_bloc.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_event.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_state.dart';
import 'package:catatuang_flutter/models/workspace/workspace.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_it/get_it.dart';

class WorkspaceForm extends HookWidget {
  const WorkspaceForm({super.key, this.workspace});

  final Workspace? workspace;
  bool get isEditing => workspace != null;

  void save(BuildContext context, {required String name}) {
    final bloc = context.read<WorkspaceBloc>();
    if (isEditing) {
      return bloc.add(
        WorkspaceEvent.update(workspace!.id, workspace!.copyWith(name: name)),
      );
    } else {
      bloc.add(WorkspaceEvent.create(Workspace.create(name: name)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final nameController = useTextEditingController(text: workspace?.name);

    return BlocProvider.value(
      value: GetIt.I<WorkspaceBloc>(),
      child: Container(
        padding: const .all(16.0),
        child: Column(
          mainAxisSize: .min,
          children: [
            Text(
              isEditing ? 'Edit Workspace' : 'Create Workspace',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Workspace Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            BlocBuilder<WorkspaceBloc, WorkspaceState>(
              builder: (context, state) {
                return ElevatedButton(
                  onPressed: () => save(context, name: nameController.text),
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
