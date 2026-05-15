import 'package:awesome_extensions/awesome_extensions.dart';
import 'package:catatuang_flutter/formatters/rupiah_text_formatter.dart';
import 'package:catatuang_flutter/presentations/forms/workspace_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_bloc.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_event.dart';
import 'package:catatuang_flutter/blocs/workspace/workspace_state.dart';
import 'package:catatuang_flutter/models/workspace/workspace.dart';
import 'package:catatuang_flutter/services/service_locator.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class WorkspaceScreen extends HookWidget {
  const WorkspaceScreen({super.key});

  void showWorkspaceForm(
    BuildContext context,
    ValueNotifier<bool> isBottomSheetOpen, {
    Workspace? workspace,
  }) {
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

  @override
  Widget build(BuildContext context) {
    final isBottomSheetOpen = useState(false);

    final workspaceBloc = useMemoized(
      () => ServiceLocator.getIt<WorkspaceBloc>(),
    );

    useEffect(() {
      workspaceBloc.add(WorkspaceEvent.getAll());
      return null;
    }, []);

    return MultiBlocProvider(
      providers: [BlocProvider.value(value: workspaceBloc)],
      child: Scaffold(
        body: Padding(
          padding: const .symmetric(vertical: 16),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Padding(
                padding: const .only(top: 16, left: 16, right: 16),
                child: Text(
                  'Workspaces',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              Padding(
                padding: const .only(left: 16, right: 16),
                child: Text(
                  'Manage your workspaces, you can add, edit, and delete them',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: BlocBuilder<WorkspaceBloc, WorkspaceState>(
                  builder: (context, workspaceState) {
                    return workspaceState.when(
                      initial: () =>
                          const Center(child: Text('Initializing...')),
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                      success: (workspaces) => ListView.separated(
                        itemCount: workspaces.length,
                        itemBuilder: (context, index) {
                          final workspace = workspaces[index];
                          final summaryAmount =
                              workspace.transactionSummary?.totalBalance ?? 0;
                          final formattedSummaryAmount = RupiahTextFormatter()
                              .format(summaryAmount);

                          return InkWell(
                            onTap: () => showWorkspaceForm(
                              context,
                              isBottomSheetOpen,
                              workspace: workspace,
                            ),
                            child: Container(
                              padding: const .all(16),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      workspace.name,
                                      style: context.textTheme.bodyLarge,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  if (summaryAmount < 0)
                                    const Icon(
                                      Icons.arrow_downward,
                                      color: Colors.red,
                                      size: 16,
                                    ),
                                  if (summaryAmount > 0)
                                    const Icon(
                                      Icons.arrow_upward,
                                      color: Colors.green,
                                      size: 16,
                                    ),
                                  Text(formattedSummaryAmount),
                                ],
                              ),
                            ),
                          );
                        },
                        separatorBuilder: (BuildContext context, int index) {
                          return Container(height: 1, color: Colors.grey[300]);
                        },
                      ),
                      error: (message) =>
                          Center(child: Text('Error: $message')),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: Builder(
          builder: (context) {
            return FloatingActionButton(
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
