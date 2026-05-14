import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'services/service_locator.dart';
import 'router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ServiceLocator.setup();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Catat Uang',
      theme: FlexThemeData.light(scheme: FlexScheme.shadRose),
      darkTheme: FlexThemeData.dark(scheme: FlexScheme.shadRose),
      themeMode: ThemeMode.light,
      routerConfig: AppRouter.router,
    );
  }
}
