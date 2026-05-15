import 'package:awesome_extensions/awesome_extensions_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/auth/auth_state.dart';
import '../../blocs/auth/auth_event.dart';

class RegisterScreen extends HookWidget {
  const RegisterScreen({super.key});

  void _register(
    BuildContext context, {
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) {
    if (password != confirmPassword) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Passwords do not match')));
      return;
    }

    final authBloc = context.read<AuthBloc>();
    authBloc.add(
      AuthEvent.register(email: email, password: password, name: name),
    );
  }

  @override
  Widget build(BuildContext context) {
    final nameController = useTextEditingController();
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final confirmPasswordController = useTextEditingController();

    final isPasswordVisible = useState<bool>(false);
    final isConfirmPasswordVisible = useState<bool>(false);
    final formKey = useMemoized(() => GlobalKey<FormState>());

    return BlocProvider.value(
      value: GetIt.I<AuthBloc>(),
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          state.whenOrNull(
            authenticated: (_) {
              context.showSnackBar(message: 'Registration successful!');
              context.go('/main/home');
            },
            error: (message) {
              context.showSnackBar(message: 'Registration failed: $message');
            },
          );
        },
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            final isLoading = state.maybeWhen(
              loading: () => true,
              orElse: () => false,
            );

            return Scaffold(
              body: Padding(
                padding: const .all(16.0),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisAlignment: .center,
                    children: [
                      Text('Register', style: context.textTheme.headlineMedium),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: nameController,
                        decoration: const InputDecoration(
                          labelText: 'Name',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(8.0),
                            ),
                          ),
                        ),
                        autovalidateMode: .onUserInteractionIfError,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: emailController,
                        decoration: const InputDecoration(
                          labelText: 'Email',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(8.0),
                            ),
                          ),
                        ),
                        keyboardType: TextInputType.emailAddress,
                        autovalidateMode: .onUserInteractionIfError,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: passwordController,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(8.0),
                            ),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              isPasswordVisible.value
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () => isPasswordVisible.value =
                                !isPasswordVisible.value,
                          ),
                        ),
                        obscureText: !isPasswordVisible.value,
                        autovalidateMode: .onUserInteractionIfError,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: confirmPasswordController,
                        decoration: InputDecoration(
                          labelText: 'Confirm Password',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(8.0),
                            ),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              isConfirmPasswordVisible.value
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () => isConfirmPasswordVisible.value =
                                !isConfirmPasswordVisible.value,
                          ),
                        ),
                        obscureText: !isConfirmPasswordVisible.value,
                        autovalidateMode: .onUserInteractionIfError,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please confirm your password';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: BlocBuilder<AuthBloc, AuthState>(
                          builder: (context, state) {
                            return SizedBox(
                              height: 48,
                              child: FilledButton.icon(
                                onPressed: isLoading
                                    ? null
                                    : () {
                                        if (!formKey.currentState!.validate()) {
                                          return;
                                        }
                                        _register(
                                          context,
                                          name: nameController.text,
                                          email: emailController.text,
                                          password: passwordController.text,
                                          confirmPassword:
                                              confirmPasswordController.text,
                                        );
                                      },
                                icon: isLoading
                                    ? const CircularProgressIndicator()
                                    : const Icon(Icons.person_add),
                                label: const Text('Register'),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () {
                          GoRouterHelper(context).pop();
                        },
                        child: const Text('Already have an account? Login'),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
