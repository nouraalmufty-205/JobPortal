import 'package:flutter/material.dart';
import 'splash_screen.dart';

void main() {
  runApp(const JobieApp());
}

class JobieApp extends StatelessWidget {
  const JobieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Jobie',
      theme: ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: const Color(0xFFFBF6FF),
      ),
      home: const SplashScreen(),
    );
  }
}
