import 'dart:developer';
import 'package:diary_app/core/constants/app_colors.dart';
import 'package:diary_app/core/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';

class ForgotPasswordForm extends StatelessWidget {
  const ForgotPasswordForm({super.key});

  FormGroup _buildForm() => FormGroup({
    'email': FormControl<String>(
      validators: [Validators.required, Validators.email],
    ),
  });

  @override
  Widget build(BuildContext context) {
    return ReactiveFormBuilder(
      form: _buildForm,
      builder: (context, form, child) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomTextField(
              formControlName: 'email',
              labelText: 'Enter your email',
              prefixIcon: Icons.email_outlined,
              validationMessages: {
                'required': (_) => 'Email is required to reset password',
                'email': (_) => 'Please enter a valid email address',
              },
            ),
            const SizedBox(height: 27),
            ReactiveFormConsumer(
              builder: (context, form, child) {
                return CustomButton(
                  text: 'Submit',
                  onPressed: form.valid
                      ? () {
                          log('Password reset requested for: ${form.value}');
                          Navigator.pushReplacementNamed(
                            context,
                            AppRoutes.forgotPasswordSent,
                          );
                        }
                      : null,
                );
              },
            ),
            const SizedBox(height: 17),
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: AppColors.primary, width: 0.96),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Back',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
