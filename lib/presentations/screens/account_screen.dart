import 'package:awesome_extensions/awesome_extensions_flutter.dart';
import 'package:catatuang_flutter/blocs/auth/auth_event.dart';
import 'package:catatuang_flutter/blocs/authenticated_user/authenticated_user_bloc.dart';
import 'package:catatuang_flutter/blocs/authenticated_user/authenticated_user_event.dart';
import 'package:catatuang_flutter/blocs/authenticated_user/authenticated_user_state.dart';
import 'package:catatuang_flutter/models/user/user.dart';
import 'package:catatuang_flutter/presentations/forms/authenticated_user_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_it/get_it.dart';
import 'package:image_picker/image_picker.dart';
import '../../blocs/auth/auth_bloc.dart';

class AccountScreen extends HookWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isBottomSheetOpen = useState(false);
    final authBloc = useMemoized(() => GetIt.I<AuthBloc>());
    final authenticatedUserBloc = useMemoized(
      () => GetIt.I<AuthenticatedUserBloc>(),
    );

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: authBloc),
        BlocProvider.value(
          value: authenticatedUserBloc..add(AuthenticatedUserEvent.load()),
        ),
      ],
      child: BlocBuilder<AuthenticatedUserBloc, AuthenticatedUserState>(
        builder: (context, state) {
          final user = state.maybeWhen(
            loaded: (user) => user,
            orElse: () => null,
          );

          return Scaffold(
            appBar: AppBar(title: const Text('Account')),
            body: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const SizedBox(height: 32),
                  // Profile Picture
                  Center(
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 60,
                          backgroundColor: Colors.grey.shade200,
                          backgroundImage: user?.avatar != null
                              ? NetworkImage(user!.avatar!)
                              : null,
                          child: user?.avatar == null
                              ? const Icon(Icons.person, size: 60)
                              : null,
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child:
                              BlocBuilder<
                                AuthenticatedUserBloc,
                                AuthenticatedUserState
                              >(
                                builder: (context, state) {
                                  return IconButton.filled(
                                    icon: const Icon(Icons.edit),
                                    onPressed: () async {
                                      final picker = ImagePicker();
                                      final XFile? image = await picker
                                          .pickImage(
                                            source: ImageSource.gallery,
                                          );

                                      if (image != null && context.mounted) {
                                        context.read<AuthenticatedUserBloc>().add(
                                          AuthenticatedUserEvent.updateProfilePicture(
                                            filePath: image.path,
                                          ),
                                        );
                                      }
                                    },
                                  );
                                },
                              ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  // User Details
                  Row(
                    mainAxisAlignment: .center,
                    spacing: 4,
                    children: [
                      Text(
                        user?.name ?? 'Unknown',
                        style: Theme.of(context).textTheme.headlineSmall,
                        textAlign: TextAlign.center,
                      ),
                      IconButton.filled(
                        onPressed: () {
                          _showEditNameBottomSheet(
                            context,
                            isBottomSheetOpen,
                            user: user,
                          );
                        },
                        icon: const Icon(Icons.edit),
                      ),
                    ],
                  ),
                  Text(
                    user?.email ?? 'No email',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                  Spacer(),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () {
                        _showLogoutDialog(context);
                      },
                      child: const Text('Logout'),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: FilledButton(
                      onPressed: () {
                        _showDeleteAccountDialog(context);
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Hapus Akun'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showEditNameBottomSheet(
    BuildContext context,
    ValueNotifier<bool> isBottomSheetOpen, {
    User? user,
  }) {
    final controller = showBottomSheet(
      context: context,
      enableDrag: true,
      builder: (context) => UserForm(user: user),
    );

    isBottomSheetOpen.value = true;

    controller.closed.then((_) {
      isBottomSheetOpen.value = false;
    });
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext _) {
        return AlertDialog(
          title: const Text('Konfirmasi Logout'),
          content: const Text('Apakah Anda yakin ingin logout?'),
          actions: [
            TextButton(
              onPressed: () {
                context.pop();
              },
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                context.read<AuthBloc>().add(AuthEvent.logout());
                context.pop();
              },
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext _) {
        return AlertDialog(
          title: const Text('Konfirmasi Hapus Akun'),
          content: const Text(
            'Apakah Anda yakin ingin menghapus akun? Tindakan ini tidak dapat dibatalkan.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                context.pop();
              },
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                context.read<AuthenticatedUserBloc>().add(
                  AuthenticatedUserEvent.deleteAccount(),
                );
                context.pop();
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }
}
