import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

class MainScreen extends HookWidget {
  const MainScreen({super.key, required this.child});

  final Widget child;

  static const List<String> _routes = [
    '/main/home',
    '/main/workspace',
    '/main/wallets',
    '/main/transactions',
    '/main/account',
  ];

  static const List<String> _labels = [
    'Home',
    'Workspace',
    'Wallets',
    'Transactions',
    'Account',
  ];

  static const List<IconData> _icons = [
    Icons.home,
    Icons.work,
    Icons.wallet,
    Icons.account_balance_wallet,
    Icons.person,
  ];

  @override
  Widget build(BuildContext context) {
    final selectedIndex = useState(0);

    void onItemTapped(int index) {
      selectedIndex.value = index;
      context.go(_routes[index]);
    }

    return SafeArea(
      child: Scaffold(
        body: child,
        bottomNavigationBar: Container(
          height: 54,
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: .spaceAround,
            children: _routes.map((route) {
              if (route == _routes[selectedIndex.value]) {
                return SizedBox(
                  height: 48,
                  child: FilledButton.icon(
                    icon: Icon(_icons[_routes.indexOf(route)]),
                    label: Text(_labels[_routes.indexOf(route)]),
                    onPressed: () => onItemTapped(_routes.indexOf(route)),
                  ),
                );
              } else {
                return IconButton(
                  icon: Icon(_icons[_routes.indexOf(route)]),
                  onPressed: () => onItemTapped(_routes.indexOf(route)),
                );
              }
            }).toList(),
          ),
        ),
        // bottomNavigationBar: BottomNavigationBar(
        //   items: const <BottomNavigationBarItem>[
        //     BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        //     BottomNavigationBarItem(icon: Icon(Icons.work), label: 'Workspace'),
        //     BottomNavigationBarItem(icon: Icon(Icons.wallet), label: 'Wallets'),
        //     BottomNavigationBarItem(
        //       icon: Icon(Icons.receipt),
        //       label: 'Transactions',
        //     ),
        //     BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Members'),
        //   ],
        //   currentIndex: _selectedIndex,
        //   selectedItemColor: context.colorScheme.primary,
        //   unselectedItemColor: Colors.black45,
        //   onTap: _onItemTapped,
        // ),
      ),
    );
  }
}
