import 'package:diary_app/features/auth/widgets/auth_header.dart';
import 'package:flutter/material.dart';
import '../widgets/signup_form.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [AuthHeader(), SizedBox(height: 37), SignupForm()],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
