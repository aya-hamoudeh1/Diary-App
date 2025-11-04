import 'package:diary_app/features/diary/providers/diary_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reactive_forms/reactive_forms.dart';
import '../../../../core/widgets/custom_button.dart';

class SaveButton extends StatelessWidget {
  final VoidCallback onSave;

  const SaveButton({super.key, required this.onSave});

  @override
  Widget build(BuildContext context) {
    return ReactiveFormConsumer(
      builder: (context, form, child) {
        final isLoading = context.watch<DiaryProvider>().isLoading;

        return CustomButton(
          text: 'Save',
          isLoading: isLoading,
          onPressed: (form.valid && !isLoading) ? onSave : null,
        );
      },
    );
  }
}
