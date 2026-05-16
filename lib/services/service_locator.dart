import 'package:catatuang_flutter/blocs/authenticated_user/authenticated_user_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:pocketbase/pocketbase.dart';
import 'pocketbase_service.dart';
import '../repositories/auth_repository.dart';
import '../repositories/transaction_repository.dart';
import '../repositories/wallet_repository.dart';
import '../repositories/workspace_repository.dart';
import '../repositories/member_repository.dart';
import '../repositories/user_repository.dart';
import '../blocs/auth/auth_bloc.dart';
import '../blocs/transaction/transaction_bloc.dart';
import '../blocs/wallet/wallet_bloc.dart';
import '../blocs/workspace/workspace_bloc.dart';
import '../blocs/member/member_bloc.dart';
import '../blocs/active_workspace/active_workspace_bloc.dart';

class ServiceLocator {
  static final GetIt _getIt = GetIt.instance;

  static GetIt get getIt => _getIt;

  static Future<void> setup() async {
    // Register PocketBaseService as a singleton
    final pocketBaseService = PocketBaseService();
    await pocketBaseService.init();

    final pb = pocketBaseService.pb;
    _getIt.registerSingleton<PocketBase>(pb);

    // Register repositories
    _getIt.registerSingleton<AuthRepository>(AuthRepository(pb));
    _getIt.registerSingleton<TransactionRepository>(TransactionRepository(pb));
    _getIt.registerSingleton<WalletRepository>(WalletRepository(pb));
    _getIt.registerSingleton<WorkspaceRepository>(WorkspaceRepository(pb));
    _getIt.registerSingleton<MemberRepository>(MemberRepository(pb));
    _getIt.registerSingleton<UserRepository>(UserRepository(pb));

    // Register blocs
    _getIt.registerSingleton<AuthBloc>(AuthBloc(_getIt<AuthRepository>()));
    _getIt.registerSingleton<AuthenticatedUserBloc>(AuthenticatedUserBloc(_getIt<UserRepository>()));
    _getIt.registerSingleton<TransactionBloc>(
      TransactionBloc(_getIt<TransactionRepository>()),
    );
    _getIt.registerSingleton<WalletBloc>(
      WalletBloc(_getIt<WalletRepository>()),
    );
    _getIt.registerSingleton<WorkspaceBloc>(
      WorkspaceBloc(_getIt<WorkspaceRepository>()),
    );
    _getIt.registerSingleton<MemberBloc>(
      MemberBloc(_getIt<MemberRepository>()),
    );
    _getIt.registerSingleton<ActiveWorkspaceBloc>(
      ActiveWorkspaceBloc(const FlutterSecureStorage()),
    );
  }
}
