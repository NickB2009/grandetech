import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/landing_page.dart';

void main() {
  runApp(const GrandeTechApp());
}

class GrandeTechApp extends StatelessWidget {
  const GrandeTechApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GrandeTech',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
          brightness: Brightness.light,
        ),
        textTheme: GoogleFonts.interTextTheme(),
        useMaterial3: true,
      ),
      home: const LandingPage(),
    );
  }
} 