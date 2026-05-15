import 'package:catatuang_flutter/presentations/screens/account_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:pocketbase/pocketbase.dart';
import 'package:get_it/get_it.dart';
import '../presentations/screens/home_screen.dart';
import '../presentations/screens/login_screen.dart';
import '../presentations/screens/register_screen.dart';
import '../presentations/screens/workspace_screen.dart';
import '../presentations/screens/wallets_screen.dart';
import '../presentations/screens/transactions_screen.dart';
import '../presentations/screens/members_screen.dart';
import '../presentations/screens/main_screen.dart';

class AppRouter {
  static final PocketBase _pb = GetIt.I<PocketBase>();

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final isLoggedIn = _pb.authStore.isValid;
      final isLoginRoute = state.matchedLocation == '/login';
      final isRegisterRoute = state.matchedLocation == '/register';

      // If not logged in and not on login/register page, redirect to login
      if (!isLoggedIn && !isLoginRoute && !isRegisterRoute) {
        return '/login';
      }

      // If logged in and on login/register page, redirect to home
      if (isLoggedIn && (isLoginRoute || isRegisterRoute)) {
        return '/main/home';
      }

      // No redirect needed
      return null;
    },
    routes: [
      GoRoute(path: '/', redirect: (context, state) => '/main/home'),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => MainScreen(child: child),
        routes: [
          GoRoute(
            path: '/main/home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/main/workspace',
            builder: (context, state) => const WorkspaceScreen(),
          ),
          GoRoute(
            path: '/main/wallets',
            builder: (context, state) => const WalletsScreen(),
          ),
          GoRoute(
            path: '/main/transactions',
            builder: (context, state) => const TransactionsScreen(),
          ),
          GoRoute(
            path: '/main/members',
            builder: (context, state) => const MembersScreen(),
          ),
          GoRoute(
            path: '/main/account',
            builder: (context, state) => const AccountScreen(),
          ),
        ],
      ),
    ],
  );
}
