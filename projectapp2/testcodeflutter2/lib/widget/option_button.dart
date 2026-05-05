import 'package:flutter/material.dart';

// Widget reusable + interaktif
class OptionButton extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const OptionButton({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(15),
        alignment: Alignment.center,

        decoration: BoxDecoration(
          color: isSelected ? Colors.orange : Colors.white, // highlight
          border: Border.all(),
          borderRadius: BorderRadius.circular(15),
        ),

        child: Text(text, textAlign: TextAlign.center),
      ),
    );
  }
}
