import 'package:flutter/material.dart';
import 'screens/menu_screen.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // ✅ REQUIRED
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Stories',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: AppTheme.background,
        colorScheme: const ColorScheme.light(
          primary: AppTheme.gold,
          secondary: AppTheme.textPrimary,
          background: AppTheme.background,
        ),
      ),
      home: MenuScreen(),
    );
  }
}
