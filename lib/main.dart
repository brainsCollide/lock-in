import 'package:flutter/material.dart';
import 'presentation/onboarding/start_up_page.dart';

void main() {
  runApp(const LockInApp());
}

class LockInApp extends StatelessWidget {
  const LockInApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lock-In',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0E1624),
        fontFamily: 'Inter',
        colorScheme: const ColorScheme.dark(primary: Color(0xFF3B82F6)),
      ),
      home: const StartUpPage(),
    );
  }
}
