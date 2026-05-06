import 'package:catatuang_flutter/forms/workspace_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_bloc.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_event.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_state.dart';
import 'package:catatuang_flutter/models/workspace/workspace.dart';
import 'package:catatuang_flutter/services/service_locator.dart';
import 'package:go_router/go_router.dart';

class WorkspaceScreen extends StatelessWidget {
  const WorkspaceScreen({super.key});

  void showWorkspaceForm(BuildContext context, {Workspace? workspace}) {
    showBottomSheet(
      context: context,
      enableDrag: true,
      builder: (context) => WorkspaceForm(workspace: workspace),
    );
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
    return BlocProvider.value(
      value: ServiceLocator.getIt<WorkspaceBloc>()
        ..add(WorkspaceEvent.getAll()),
      child: BlocListener<WorkspaceBloc, WorkspaceState>(
        listener: (context, state) {
          state.whenOrNull(success: (_) => context.pop());
        },
        child: Scaffold(
          appBar: AppBar(title: const Text('Workspaces')),
          body: BlocBuilder<WorkspaceBloc, WorkspaceState>(
            builder: (context, state) {
              return state.when(
                initial: () => const Center(child: Text('Initializing...')),
                loading: () => const Center(child: CircularProgressIndicator()),
                success: (workspaces) => ListView.builder(
                  itemCount: workspaces.length,
                  itemBuilder: (context, index) {
                    final workspace = workspaces[index];
                    return ListTile(
                      dense: true,
                      selected: true,
                      title: Text(workspace.name),
                      trailing: PopupMenuButton<String>(
                        icon: Icon(Icons.more_vert),
                        onSelected: (value) {
                          if (value == 'Activate') {
                          } else if (value == 'Edit') {
                            showWorkspaceForm(context, workspace: workspace);
                          } else if (value == 'Delete') {
                            deleteWorkspace(context, workspace.id);
                          }
                        },
                        itemBuilder: (context) => [
                          const PopupMenuItem(
                            value: 'Activate',
                            child: Text('Activate'),
                          ),
                          const PopupMenuItem(
                            value: 'Edit',
                            child: Text('Edit'),
                          ),
                          const PopupMenuItem(
                            value: 'Delete',
                            child: Text('Delete'),
                          ),
                        ],
                      ),
                      // trailing: Row(
                      //   mainAxisSize: MainAxisSize.min,
                      //   children: [
                      //     IconButton(
                      //       icon: const Icon(Icons.edit),
                      //       onPressed: () => showWorkspaceForm(
                      //         context,
                      //         workspace: workspace,
                      //       ),
                      //     ),
                      //     IconButton(
                      //       icon: const Icon(Icons.delete),
                      //       onPressed: () =>
                      //           deleteWorkspace(context, workspace.id),
                      //     ),
                      //   ],
                      // ),
                    );
                  },
                ),
                error: (message) => Center(child: Text('Error: $message')),
              );
            },
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => showWorkspaceForm(context),
            child: const Icon(Icons.add),
          ),
        ),
      ),
    );
  }
}
