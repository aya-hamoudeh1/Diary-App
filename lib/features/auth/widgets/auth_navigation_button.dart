import 'package:flutter/material.dart';

class AuthNavigationButton extends StatelessWidget {
  final String? label;
  final String buttonText;
  final VoidCallback onPressed;

  const AuthNavigationButton({
    super.key,
    this.label,
    required this.buttonText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(label ?? ''),
        TextButton(
          onPressed: onPressed,
          child: Text(
            buttonText,
            style: const TextStyle(
              color: Color(0xff1272CA),
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }
}
