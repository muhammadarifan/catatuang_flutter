import 'package:catatuang_flutter/forms/member_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:catatuang_flutter/blocs/member/member_bloc.dart';
import 'package:catatuang_flutter/blocs/member/member_event.dart';
import 'package:catatuang_flutter/blocs/member/member_state.dart';
import 'package:catatuang_flutter/models/member/member.dart';
import 'package:catatuang_flutter/services/service_locator.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class MembersScreen extends HookWidget {
  const MembersScreen({super.key});

  void showMemberForm(BuildContext context, ValueNotifier<bool> isBottomSheetOpen, {Member? member}) {
    final controller = showBottomSheet(
      context: context,
      enableDrag: true,
      builder: (context) => MemberForm(member: member),
    );

    isBottomSheetOpen.value = true;

    controller.closed.then((_) {
      isBottomSheetOpen.value = false;
    });
  }

  void deleteMember(BuildContext context, String id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Member'),
        content: const Text('Are you sure you want to delete this member?'),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<MemberBloc>().add(MemberEvent.delete(id));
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

    final memberBloc = useMemoized(() => ServiceLocator.getIt<MemberBloc>());

    useEffect(() {
      memberBloc.add(MemberEvent.getAll());
      return null;
    }, []);

    return BlocProvider.value(
      value: memberBloc,
      child: Scaffold(
        appBar: AppBar(title: const Text('Members')),
        body: BlocBuilder<MemberBloc, MemberState>(
          builder: (context, state) {
            return state.when(
              initial: () => const Center(child: Text('Initializing...')),
              loading: () => const Center(child: CircularProgressIndicator()),
              success: (members) => ListView.builder(
                  itemCount: members.length,
                  itemBuilder: (context, index) {
                    final member = members[index];
                    final date = DateFormat(
                      'dd MMM yyyy',
                    ).format(member.created);
                    return ListTile(
                      dense: true,
                      title: Text(member.name),
                      subtitle: Text('Email: ${member.email}, Date: $date'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () =>
                                showMemberForm(context, isBottomSheetOpen, member: member),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () => deleteMember(context, member.id),
                          ),
                        ],
                      ),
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
                    showMemberForm(context, isBottomSheetOpen);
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
