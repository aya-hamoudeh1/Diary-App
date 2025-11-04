import 'package:flutter/material.dart';
import 'package:diary_app/core/constants/app_colors.dart';

Future<void> showSuccessDialog({
  required BuildContext context,
  required String title,
  required String content,
  VoidCallback? onConfirm,
}) {
  return showDialog(
    context: context,
    builder: (ctx) =>
        AlertDialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15)),
          title: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 28),
              const SizedBox(width: 10),
              Text(title, style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          ),
          content: Text(content, style: const TextStyle(fontSize: 16)),
          actions: [
            TextButton(
              onPressed: onConfirm ?? () => Navigator.of(ctx).pop(),
              child: const Text(
                'OK',
                style: TextStyle(
                    color: AppColors.primary, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
  );
}

Future<void> showErrorDialog({
  required BuildContext context,
  required String title,
  required String content,
}) {
  return showDialog(
    context: context,
    builder: (ctx) =>
        AlertDialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15)),
          title: Row(
            children: [
              const Icon(Icons.error, color: AppColors.red, size: 28),
              const SizedBox(width: 10),
              Text(title, style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          ),
          content: Text(content, style: const TextStyle(fontSize: 16)),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text(
                'Dismiss',
                style: TextStyle(
                    color: AppColors.primary, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
  );
}