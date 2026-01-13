import 'package:flutter/material.dart';
import 'package:meditaka/core/theam/theam.dart';
import 'package:meditaka/features/splash/presuntation/pages/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meditaka',
      theme: themeData,
      home: const SplashPage(),
    );
  }
}
