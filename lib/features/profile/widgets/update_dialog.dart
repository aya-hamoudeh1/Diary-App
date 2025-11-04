import 'package:diary_app/core/constants/app_colors.dart';
import 'package:diary_app/core/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

enum UpdateDialogType { username, email, password }

class UpdateDialog extends StatelessWidget {
  final UpdateDialogType type;

  final Function(Map<String, dynamic> value) onSave;

  const UpdateDialog({super.key, required this.type, required this.onSave});

  FormGroup _buildForm() {
    if (type == UpdateDialogType.password) {
      return fb.group(
        {
          'oldPassword': FormControl<String>(validators: [Validators.required]),
          'newPassword': FormControl<String>(
            validators: [Validators.required, Validators.minLength(8)],
          ),
          'confirmPassword': FormControl<String>(
            validators: [Validators.required],
          ),
        },
        [
          Validators.mustMatch(
            'newPassword',
            'confirmPassword',
            markAsDirty: false,
          ),
        ],
      );
    }
    return fb.group({
      'value': FormControl<String>(
        validators: [
          Validators.required,
          if (type == UpdateDialogType.email) Validators.email,
        ],
      ),
    });
  }

  String _getTitle() {
    switch (type) {
      case UpdateDialogType.username:
        return 'Update Username';
      case UpdateDialogType.email:
        return 'Update Email';
      case UpdateDialogType.password:
        return 'Update Password';
    }
  }

  List<Widget> _buildFormFields() {
    if (type == UpdateDialogType.password) {
      return [
        CustomTextField(
          formControlName: 'oldPassword',
          labelText: 'Input old Password',
          labelStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
          obscureText: true,
          validationMessages: {'required': (_) => 'Old password is required'},
        ),
        const SizedBox(height: 10),
        CustomTextField(
          formControlName: 'newPassword',
          labelText: 'Input new Password',
          labelStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
          obscureText: true,
          validationMessages: {
            'required': (_) => 'New password is required',
            'minLength': (_) => 'Must be at least 8 characters',
          },
        ),
        const SizedBox(height: 10),
        CustomTextField(
          formControlName: 'confirmPassword',
          labelText: 'Match new Password',
          labelStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
          obscureText: true,
          validationMessages: {
            'required': (_) => 'Please confirm your password',
            'mustMatch': (_) => 'Passwords do not match',
          },
        ),
      ];
    }

    return [
      CustomTextField(
        formControlName: 'value',
        labelText: type == UpdateDialogType.username
            ? 'Enter new Username'
            : 'Enter new Email',
        labelStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        validationMessages: {
          'required': (_) => 'Value is required',
          'email': (_) => 'Enter a valid email',
        },
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(27)),
      backgroundColor: Colors.white,
      contentPadding: const EdgeInsets.all(24),
      content: ReactiveFormBuilder(
        form: _buildForm,
        builder: (context, form, child) {
          return SizedBox(
            width: 388,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    _getTitle(),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 60),
                  ..._buildFormFields(),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ReactiveFormConsumer(
                        builder: (context, form, child) {
                          return TextButton(
                            onPressed: form.valid
                                ? () {
                                    onSave(form.value);
                                  }
                                : null,
                            child: Text(
                              'Save',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 16),
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
