import 'package:flutter/material.dart';
import '../screens/auth/onboarding_screen.dart';

class SibandoApp extends StatelessWidget {
  const SibandoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Sibando',
      debugShowCheckedModeBanner: false,
      home: OnboardingScreen(),
    );
  }
}
