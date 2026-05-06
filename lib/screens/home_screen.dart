import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:pocketbase/pocketbase.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pb = GetIt.I<PocketBase>();

    return Column(
      children: [
        AppBar(
          title: const Text('Home'),
          actions: [
            IconButton(
              onPressed: () {
                pb.authStore.clear();
                context.go('/login');
              },
              icon: const Icon(Icons.logout),
            ),
          ],
        ),
        const Expanded(
          child: Center(
            child: Text('Welcome to Catat Uang!'),
          ),
        ),
      ],
    );
  }
}