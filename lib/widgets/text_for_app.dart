import 'package:flutter/material.dart';

class TextForApp extends StatelessWidget {
  final String text;
  final double fontSize;
  const TextForApp({super.key, required this.text, required this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: Colors.white,
        fontSize: fontSize,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
