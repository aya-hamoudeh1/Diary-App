import 'dart:developer';
import 'package:diary_app/core/constants/app_colors.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

class TermsAndConditionsCheckbox extends StatelessWidget {
  const TermsAndConditionsCheckbox({super.key});

  @override
  Widget build(BuildContext context) {
    final form = ReactiveForm.of(context) as FormGroup?;
    final control = form?.control('termsAccepted');

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: ReactiveCheckbox(formControlName: 'termsAccepted'),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text.rich(
            TextSpan(
              text: 'I accept ',
              style: const TextStyle(fontSize: 12, color: AppColors.textDark),
              children: [
                TextSpan(
                  text: 'Terms and Condition',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      log('Navigate to Terms page');
                    },
                ),
                const TextSpan(
                  text: ' and ',
                  style: TextStyle(fontSize: 12, color: AppColors.textDark),
                ),
                TextSpan(
                  text: 'Privacy Policy',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      log('Navigate to Privacy Policy page');
                    },
                ),
              ],
            ),
          ),
        ),
        if (control != null && control.invalid && control.touched)
          const Tooltip(
            message: 'You must accept the terms to continue',
            child: Padding(
              padding: EdgeInsets.only(left: 4.0),
              child: Icon(Icons.error_outline, color: Colors.red, size: 20),
            ),
          ),
      ],
    );
  }
}
