import 'package:flutter/material.dart';
import 'package:testcodeflutter2/screen/screen1.dart';

// Entry point aplikasi
void main() {
  runApp(const MyApp());
}

// Root widget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ScreenOne(), // Halaman pertama
    );
  }
}
