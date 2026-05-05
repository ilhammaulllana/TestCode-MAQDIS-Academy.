import 'package:flutter/material.dart';

// Widget reusable untuk kotak kecil di atas
class SmallBox extends StatelessWidget {
  final String text;

  const SmallBox({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      height: 60,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 10),
      ),
    );
  }
}
