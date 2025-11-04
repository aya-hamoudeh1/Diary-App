import 'package:flutter/material.dart';
import 'package:diary_app/core/widgets/gradient_text.dart';

class AppTitle extends StatelessWidget {
  const AppTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        GradientText(
          'Memories',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
          gradient: LinearGradient(
            colors: <Color>[Color(0xff1271CA), Color(0xff5D21DD)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        SizedBox(width: 3),
        GradientText(
          'Recorder',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
          gradient: LinearGradient(
            colors: <Color>[
              Color(0xff1271CA),
              Color(0xff152C42),
              Color(0xff282828),
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
      ],
    );
  }
}