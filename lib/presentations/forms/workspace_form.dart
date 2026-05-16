import 'package:catatuang_flutter/blocs/workspace/workspace_bloc.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_event.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_state.dart';
import 'package:catatuang_flutter/models/workspace/workspace.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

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

  void deleteWorkspace(BuildContext context, String id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Workspace'),
        content: const Text('Are you sure you want to delete this workspace?'),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<WorkspaceBloc>().add(WorkspaceEvent.delete(id));
              context.pop();
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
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
                return Row(
                  spacing: 8,
                  children: [
                    if (isEditing)
                      SizedBox(
                        height: 48,
                        child: FilledButton.icon(
                          onPressed: () =>
                              deleteWorkspace(context, workspace!.id),
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                          ),
                          icon: const Icon(Icons.delete),
                          label: const Text('Delete'),
                        ),
                      ),
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: OutlinedButton(
                          onPressed: () =>
                              save(context, name: nameController.text),
                          child: Text(isEditing ? 'Update' : 'Create'),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
