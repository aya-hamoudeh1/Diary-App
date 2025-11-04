import 'package:diary_app/core/constants/app_colors.dart';
import 'package:diary_app/core/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reactive_forms/reactive_forms.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/status_dialogs.dart';
import '../providers/auth_provider.dart';
import 'auth_navigation_button.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final FormGroup form = FormGroup({
    'email': FormControl<String>(
      validators: [Validators.required, Validators.email],
    ),
    'password': FormControl<String>(
      validators: [Validators.required, Validators.minLength(8)],
    ),
  });

  void _login() async {
    if (!form.valid) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    final enteredEmail = form.control('email').value as String;
    final enteredPassword = form.control('password').value as String;

    final success = await authProvider.login(enteredEmail, enteredPassword);

    if (!mounted) return;

    if (success) {
      await showSuccessDialog(
        context: context,
        title: 'Login Successful',
        content: 'Welcome back!',
        onConfirm: () {
          Navigator.of(context).pop();
          Navigator.of(
            context,
          ).pushNamedAndRemoveUntil(AppRoutes.home, (route) => false);
        },
      );
    } else {
      await showErrorDialog(
        context: context,
        title: 'Login Failed',
        content:
            'The email or password you entered is incorrect. Please try again.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ReactiveForm(
      formGroup: form,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CustomTextField(
            formControlName: 'email',
            labelText: 'Enter your email',
            prefixIcon: Icons.email_outlined,
            validationMessages: {
              'required': (_) => 'Email is required',
              'email': (_) => 'Please enter a valid email',
            },
          ),
          const SizedBox(height: 11),
          CustomTextField(
            formControlName: 'password',
            labelText: 'Enter your password',
            prefixIcon: Icons.lock_outline,
            obscureText: true,
            validationMessages: {
              'required': (_) => 'Password is required',
              'minLength': (error) =>
                  'Password must be at least ${(error as Map)['requiredLength']} characters',
            },
          ),
          const SizedBox(height: 16),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton(
              onPressed: () {
                Navigator.of(context).pushNamed(AppRoutes.forgotPassword);
              },
              child: const Text(
                'Forgot Password?',
                style: TextStyle(color: AppColors.textDark),
              ),
            ),
          ),
          const SizedBox(height: 22),
          ReactiveFormConsumer(
            builder: (context, formGroup, child) {
              final isLoading = context.watch<AuthProvider>().isLoading;
              return CustomButton(
                text: 'Sign In',
                isLoading: isLoading,
                onPressed: (formGroup.valid && !isLoading) ? _login : null,
              );
            },
          ),
          const SizedBox(height: 15),
          AuthNavigationButton(
            buttonText: 'Create Account',
            onPressed: () {
              Navigator.of(context).pushReplacementNamed(AppRoutes.signup);
            },
          ),
        ],
      ),
    );
  }
}
