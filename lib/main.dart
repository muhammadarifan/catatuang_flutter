import 'package:awesome_extensions/awesome_extensions_flutter.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
      theme: FlexThemeData.light(
        scheme: FlexScheme.blueM3,
      ).copyWith(textTheme: GoogleFonts.poppinsTextTheme(context.textTheme)),
      darkTheme: FlexThemeData.dark(scheme: FlexScheme.shadBlue),
      themeMode: ThemeMode.light,
      routerConfig: AppRouter.router,
    );
  }
}
