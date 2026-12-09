import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'pages/splash_page.dart';
import 'theme/cores.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  runApp(const BioVisionApp());
}

class BioVisionApp extends StatelessWidget {
  const BioVisionApp({super.key});

  @override
  Widget build(BuildContext context) {
    final borda = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Cores.borda),
    );
    return MaterialApp(
      title: 'BioVision',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Cores.teal,
          primary: Cores.teal,
          error: Cores.coral,
        ),
        scaffoldBackgroundColor: Cores.fundo,
        textTheme: ThemeData.light().textTheme.apply(
          bodyColor: Cores.texto,
          displayColor: Cores.texto,
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: Cores.teal,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: Cores.petroleo,
            side: const BorderSide(color: Cores.petroleo),
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: borda,
          enabledBorder: borda,
          focusedBorder: borda.copyWith(
            borderSide: const BorderSide(color: Cores.teal, width: 2),
          ),
          errorBorder: borda.copyWith(
            borderSide: const BorderSide(color: Cores.coral),
          ),
          focusedErrorBorder: borda.copyWith(
            borderSide: const BorderSide(color: Cores.coral, width: 2),
          ),
        ),
      ),
      home: const SplashPage(),
    );
  }
}
