import 'package:diary_app/core/widgets/gradient_text.dart';
import 'package:flutter/material.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        GradientText(
          'Memories',
          style: TextStyle(fontSize: 63.36, fontWeight: FontWeight.w800),
          gradient: LinearGradient(
            colors: <Color>[Color(0xff1271CA), Color(0xff5D21DD)],
          ),
        ),
        GradientText(
          'Recorder',
          style: TextStyle(fontSize: 40.1, fontWeight: FontWeight.w800),
          gradient: LinearGradient(
            colors: <Color>[
              Color(0xff1271CA),
              Color(0xff152C42),
              Color(0xff282828),
            ],
          ),
        ),
      ],
    );
  }
}
