import 'package:diary_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

class ContentTextField extends StatelessWidget {
  const ContentTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.secondarySoft,
        borderRadius: BorderRadius.circular(11.0),
      ),
      child: ReactiveTextField<String>(
        formControlName: 'content',
        maxLines: null,
        expands: true,
        textAlignVertical: TextAlignVertical.top,
        decoration: const InputDecoration(
          hintText: 'Type your Thoughts',
          hintStyle: TextStyle(color: AppColors.textBrown, fontSize: 18),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
