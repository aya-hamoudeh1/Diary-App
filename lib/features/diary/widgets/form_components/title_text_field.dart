import 'package:diary_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

class TitleTextField extends StatelessWidget {
  const TitleTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      decoration: BoxDecoration(
        color: AppColors.secondarySoft,
        borderRadius: BorderRadius.circular(11.0),
      ),
      child: ReactiveTextField<String>(
        formControlName: 'title',
        decoration: const InputDecoration(
          hintText: 'Set a Title',
          hintStyle: TextStyle(
            color: AppColors.textBrown,
            fontSize: 18,
            fontWeight: FontWeight.normal,
          ),
          border: InputBorder.none,
        ),
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }
}
