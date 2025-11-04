import 'package:flutter/material.dart';

class MemoryContent extends StatelessWidget {
  final String content;

  const MemoryContent({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return Text(
      content,
      style: const TextStyle(
        color: Color(0xff161616),
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 1.5,
      ),
    );
  }
}