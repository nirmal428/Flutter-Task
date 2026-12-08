
import 'package:flutter/material.dart';
import 'screen/home_page.dart';

void main() {
  runApp(const MyApp());
}

// Main application class
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

