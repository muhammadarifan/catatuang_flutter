import 'package:flutter/material.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppBar(
          title: const Text('Users'),
        ),
        const Expanded(
          child: Center(
            child: Text('Users Screen'),
          ),
        ),
      ],
    );
  }
}