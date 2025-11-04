import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MemoryHeader extends StatelessWidget {
  final String title;
  final DateTime date;

  const MemoryHeader({super.key, required this.title, required this.date});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        Text(
          DateFormat('MMMM d yyyy').format(date),
          style: const TextStyle(color: Color(0xff161616), fontSize: 18),
        ),
      ],
    );
  }
}
