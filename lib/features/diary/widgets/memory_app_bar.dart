import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class MemoryAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onShowOptions;
  const MemoryAppBar({super.key, required this.onShowOptions});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: TextButton.icon(
        onPressed: () => Navigator.of(context).pop(),
        icon: const Icon(Icons.arrow_back_sharp, color: AppColors.primary),
        label: const Text(
          'Back',
          style: TextStyle(fontSize: 18, color: AppColors.primary),
        ),
      ),
      leadingWidth: 100,
      backgroundColor: Colors.transparent,
      elevation: 0,
      actions: [
        IconButton(
          icon: const Icon(Icons.more_vert, color: Colors.black),
          onPressed: onShowOptions,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
