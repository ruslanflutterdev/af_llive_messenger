import 'package:flutter/material.dart';
import 'screens/verification_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AF Chat',
      theme: ThemeData(primarySwatch: Colors.lightGreen),
      home: const VerificationScreen(),
    );
  }
}
