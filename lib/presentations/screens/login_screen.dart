import 'package:awesome_extensions/awesome_extensions_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/auth/auth_state.dart';
import '../../blocs/auth/auth_event.dart';

class LoginScreen extends HookWidget {
  const LoginScreen({super.key});

  void _login(
    BuildContext context, {
    required String email,
    required String password,
  }) {
    final authBloc = context.read<AuthBloc>();
    authBloc.add(AuthEvent.login(email: email, password: password));
  }

  @override
  Widget build(BuildContext context) {
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final isPasswordVisible = useState<bool>(false);
    final formKey = useMemoized(() => GlobalKey<FormState>());

    final authBloc = useMemoized(() => GetIt.I<AuthBloc>());

    return BlocProvider.value(
      value: authBloc,
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          state.whenOrNull(
            authenticated: (_) {
              context.go('/main/home');
            },
            error: (message) {
              context.showSnackBar(message: 'Login failed: $message');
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
                      Text(
                        'Login to your account',
                        style: Theme.of(context).textTheme.headlineMedium,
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
                            borderRadius: BorderRadius.circular(8.0),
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
                        keyboardType: TextInputType.visiblePassword,
                        obscureText: !isPasswordVisible.value,
                        autovalidateMode: .onUserInteractionIfError,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          return null;
                        },
                        textCapitalization: TextCapitalization.words,
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: FilledButton.icon(
                          onPressed: isLoading
                              ? null
                              : () {
                                  if (!formKey.currentState!.validate()) return;
                                  _login(
                                    context,
                                    email: emailController.text,
                                    password: passwordController.text,
                                  );
                                },
                          icon: isLoading
                              ? const CircularProgressIndicator()
                              : const Icon(Icons.login),
                          label: Text('Login'),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () {
                          GoRouterHelper(context).push('/register');
                        },
                        child: const Text('Don\'t have an account? Register'),
                      ),
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: () {
                          authBloc.add(const AuthEvent.authWithGoogle());
                        },
                        child: const Text('Login with Google'),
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
