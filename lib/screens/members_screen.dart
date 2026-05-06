import 'package:catatuang_flutter/forms/member_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:catatuang_flutter/blocs/member/member_bloc.dart';
import 'package:catatuang_flutter/blocs/member/member_event.dart';
import 'package:catatuang_flutter/blocs/member/member_state.dart';
import 'package:catatuang_flutter/models/member/member.dart';
import 'package:catatuang_flutter/services/service_locator.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class MembersScreen extends StatelessWidget {
  const MembersScreen({super.key});

  void showMemberForm(BuildContext context, {Member? member}) {
    showBottomSheet(
      context: context,
      enableDrag: true,
      builder: (context) => MemberForm(member: member),
    );
  }

  void deleteMember(BuildContext context, String id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Member'),
        content: const Text(
          'Are you sure you want to delete this member?',
        ),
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
    return BlocProvider.value(
      value: ServiceLocator.getIt<MemberBloc>()
        ..add(MemberEvent.getAll()),
      child: BlocListener<MemberBloc, MemberState>(
        listener: (context, state) {
          // Close bottom sheet on success
          state.whenOrNull(success: (_) => context.pop());
        },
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
                            onPressed: () => showMemberForm(
                              context,
                              member: member,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () =>
                                deleteMember(context, member.id),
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
          floatingActionButton: FloatingActionButton(
            onPressed: () => showMemberForm(context),
            child: const Icon(Icons.add),
          ),
        ),
      ),
    );
  }
}