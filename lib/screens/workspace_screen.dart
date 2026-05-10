import 'package:catatuang_flutter/forms/workspace_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_bloc.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_event.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_state.dart';
import 'package:catatuang_flutter/blocs/active_workspace/active_workspace_bloc.dart';
import 'package:catatuang_flutter/blocs/active_workspace/active_workspace_event.dart';
import 'package:catatuang_flutter/blocs/active_workspace/active_workspace_state.dart';
import 'package:catatuang_flutter/models/workspace/workspace.dart';
import 'package:catatuang_flutter/services/service_locator.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

class WorkspaceScreen extends HookWidget {
  const WorkspaceScreen({super.key});

  void showWorkspaceForm(BuildContext context, ValueNotifier<bool> isBottomSheetOpen, {Workspace? workspace}) {
    final controller = showBottomSheet(
      context: context,
      enableDrag: true,
      builder: (context) => WorkspaceForm(workspace: workspace),
    );

    isBottomSheetOpen.value = true;

    controller.closed.then((_) {
      isBottomSheetOpen.value = false;
    });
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
    final isBottomSheetOpen = useState(false);

    final workspaceBloc = useMemoized(() => ServiceLocator.getIt<WorkspaceBloc>());
    final activeWorkspaceBloc = useMemoized(() => ServiceLocator.getIt<ActiveWorkspaceBloc>());

    useEffect(() {
      workspaceBloc.add(WorkspaceEvent.getAll());
      activeWorkspaceBloc.add(ActiveWorkspaceEvent.getActive());
      return null;
    }, []);

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: workspaceBloc),
        BlocProvider.value(value: activeWorkspaceBloc),
      ],
      child: Scaffold(
        appBar: AppBar(title: const Text('Workspaces')),
        body: BlocBuilder<WorkspaceBloc, WorkspaceState>(
          builder: (context, workspaceState) {
            return workspaceState.when(
              initial: () => const Center(child: Text('Initializing...')),
              loading: () => const Center(child: CircularProgressIndicator()),
              success: (workspaces) =>
                  BlocBuilder<ActiveWorkspaceBloc, ActiveWorkspaceState>(
                    builder: (context, activeState) {
                      return ListView.builder(
                          itemCount: workspaces.length,
                          itemBuilder: (context, index) {
                            final workspace = workspaces[index];
                            final isActive =
                                activeState.whenOrNull(
                                  success: (id) => id == workspace.id,
                                ) ??
                                false;
                            return ListTile(
                              dense: true,
                              selected: isActive,
                              title: Text(
                                '${workspace.name} ${isActive ? 'Active' : null}',
                              ),
                              subtitle: Text(
                                (workspace.transactionSummary?.totalBalance ??
                                        0)
                                    .toString(),
                              ),
                              trailing: PopupMenuButton<String>(
                                icon: Icon(Icons.more_vert),
                                onSelected: (value) {
                                  if (value == 'Activate') {
                                    context.read<ActiveWorkspaceBloc>().add(
                                      ActiveWorkspaceEvent.setActive(
                                        workspace.id,
                                      ),
                                    );
                                   } else if (value == 'Edit') {
                                     showWorkspaceForm(
                                       context,
                                       isBottomSheetOpen,
                                       workspace: workspace,
                                     );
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
                        );
                      },
                    ),
                error: (message) => Center(child: Text('Error: $message')),
              );
            },
          ),
          floatingActionButton: Builder(
            builder: (context) {
              return FloatingActionButton.small(
                onPressed: () {
                  if (isBottomSheetOpen.value) {
                    context.pop();
                  } else {
                    showWorkspaceForm(context, isBottomSheetOpen);
                  }
                },
                child: Icon(isBottomSheetOpen.value ? Icons.close : Icons.add),
              );
            },
          ),
        ),
    );
  }
}
