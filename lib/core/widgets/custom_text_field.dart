import 'package:diary_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

class CustomTextField extends StatelessWidget {
  final String formControlName;
  final String labelText;
  final IconData? prefixIcon;
  final bool obscureText;
  final Map<String, String Function(Object)>? validationMessages;
  final double? fontSize;
  final TextStyle? labelStyle;

  const CustomTextField({
    super.key,
    required this.formControlName,
    required this.labelText,
    this.prefixIcon,
    this.obscureText = false,
    this.validationMessages,
    this.fontSize,
    this.labelStyle,
  });

  @override
  Widget build(BuildContext context) {
    final defaultStyle = TextStyle(
      fontSize: fontSize ?? 18,
      color: AppColors.textDark,
    );
    return ReactiveTextField(
      formControlName: formControlName,
      obscureText: obscureText,
      validationMessages: validationMessages,
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: labelStyle != null
            ? defaultStyle.merge(labelStyle)
            : defaultStyle,
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: AppColors.textDark)
            : null,
        filled: true,
        fillColor: AppColors.secondarySoft,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(
            color: Theme.of(context).primaryColor,
            width: 2,
          ),
        ),
      ),
    );
  }
}
