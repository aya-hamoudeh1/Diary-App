import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:diary_app/core/router/app_router.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/status_dialogs.dart';
import '../providers/auth_provider.dart';
import 'auth_navigation_button.dart';
import 'terms_and_conditions_checkbox.dart';

class SignupForm extends StatefulWidget {
  const SignupForm({super.key});

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  final FormGroup form = FormGroup(
    {
      'email': FormControl<String>(
        validators: [Validators.required, Validators.email],
      ),
      'username': FormControl<String>(validators: [Validators.required]),
      'password': FormControl<String>(
        validators: [Validators.required, Validators.minLength(8)],
      ),
      'confirmPassword': FormControl<String>(),
      'termsAccepted': FormControl<bool>(validators: [Validators.requiredTrue]),
    },
    validators: [Validators.mustMatch('password', 'confirmPassword')],
  );

  void _signup() async {
    if (!form.valid) {
      form.markAllAsTouched();
      return;
    }

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final username = form.control('username').value as String;
    final email = form.control('email').value as String;
    final password = form.control('password').value as String;

    await authProvider.signup(username, email, password);

    if (!mounted) return;

    await showSuccessDialog(
      context: context,
      title: 'Account Created!',
      content:
          'Welcome, $username! Your account has been created successfully.',
      onConfirm: () {
        Navigator.of(context).pop();
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil(AppRoutes.home, (route) => false);
      },
    );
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
            formControlName: 'username',
            labelText: 'Enter your username',
            prefixIcon: Icons.person_outline,
            validationMessages: {'required': (_) => 'Username is required'},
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
          const SizedBox(height: 11),
          CustomTextField(
            formControlName: 'confirmPassword',
            labelText: 'Confirm Password',
            prefixIcon: Icons.lock_outline,
            obscureText: true,
            validationMessages: {'mustMatch': (_) => 'Passwords do not match'},
          ),
          const SizedBox(height: 25),
          const TermsAndConditionsCheckbox(),
          const SizedBox(height: 18),
          ReactiveFormConsumer(
            builder: (context, formGroup, child) {
              final isLoading = context.watch<AuthProvider>().isLoading;
              return CustomButton(
                text: 'Create Account',
                isLoading: isLoading,
                onPressed: isLoading
                    ? null
                    : () {
                        if (form.valid) {
                          _signup();
                        } else {
                          form.markAllAsTouched();
                          final termsControl = form.control('termsAccepted');
                          if (termsControl.invalid) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Please accept the Terms and Conditions to continue.',
                                ),
                                backgroundColor: Colors.orange,
                                behavior: SnackBarBehavior.floating,
                                margin: EdgeInsets.all(16),
                              ),
                            );
                          }
                        }
                      },
              );
            },
          ),
          const SizedBox(height: 17),
          AuthNavigationButton(
            buttonText: 'Login',
            onPressed: () {
              Navigator.of(context).pushReplacementNamed(AppRoutes.login);
            },
          ),
        ],
      ),
    );
  }
}
