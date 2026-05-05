import 'package:flutter/material.dart';
import 'package:testcodeflutter2/screen/game_screen.dart';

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
      home: GameScreen(), // Halaman utama
    );
  }
}
