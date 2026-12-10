import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const DukaanSaathiApp());
}

class DukaanSaathiApp extends StatelessWidget {
  const DukaanSaathiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dukaan Saathi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF1B5E20), // Deep Green
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1B5E20),
          foregroundColor: Colors.white,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
