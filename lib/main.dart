import 'package:flutter/material.dart';
import 'screens/calculator_screen.dart';

void main() {
  runApp(const ElectricalLoadApp());
}

class ElectricalLoadApp extends StatefulWidget {
  const ElectricalLoadApp({super.key});

  @override
  State<ElectricalLoadApp> createState() => _ElectricalLoadAppState();
}

class _ElectricalLoadAppState extends State<ElectricalLoadApp> {
  String _language = 'en';

  void _setLanguage(String lang) {
    setState(() {
      _language = lang;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Power Pulse',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00B4DB), // Electric Blue
          brightness: Brightness.dark,
          surface: const Color(0xFF0D1B2A), // Deep Dark Navy
          background: const Color(0xFF060D14), // Almost Black/Navy
          primary: const Color(0xFF00E5FF), // Cyber Cyan
          secondary: const Color(0xFF415A77), // Steel Blue
        ),
        scaffoldBackgroundColor: const Color(0xFF060D14),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0D1B2A),
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Color(0xFF00E5FF),
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 2.0,
          ),
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF1B263B),
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Color(0xFF415A77), width: 1),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF1B263B),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF415A77)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF415A77)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF00E5FF), width: 2),
          ),
          labelStyle: const TextStyle(color: Color(0xFF778DA9)),
          prefixIconColor: const Color(0xFF00E5FF),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00E5FF),
            foregroundColor: const Color(0xFF0D1B2A),
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 1.1),
          ),
        ),
      ),
      home: CalculatorScreen(
        language: _language,
        onLanguageChanged: _setLanguage,
      ),
    );
  }
}

