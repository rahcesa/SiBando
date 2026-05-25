import 'package:flutter/material.dart';
import 'screens/auth/onboarding_screen.dart';

void main() {
  runApp(const SibandoApp());
}

class SibandoApp extends StatelessWidget {
  const SibandoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: OnboardingScreen(),
    );
  }
}
