import 'package:flutter/material.dart';
import '../widgets/auth_header.dart';
import '../widgets/forgot_password_sent_content.dart';

class ForgotPasswordSentScreen extends StatelessWidget {
  const ForgotPasswordSentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AuthHeader(),
              SizedBox(height: 53),
              ForgotPasswordSentContent(),
            ],
          ),
        ),
      ),
    );
  }
}
