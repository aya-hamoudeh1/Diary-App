import 'package:diary_app/core/constants/app_colors.dart';
import 'package:diary_app/core/router/app_router.dart';
import 'package:diary_app/data/models/diary_entry.dart';
import 'package:diary_app/features/diary/providers/diary_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MemoryOptionsBottomSheet extends StatelessWidget {
  final DiaryEntry entry;

  const MemoryOptionsBottomSheet({super.key, required this.entry});

  void _showDeleteConfirmation(
    BuildContext context,
    DiaryProvider provider,
  ) async {
    Navigator.of(context).pop();

    final bool? shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Are you sure?'),
        content: const Text('Do you want to permanently delete this memory?'),
        actions: <Widget>[
          TextButton(
            child: const Text('No'),
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          TextButton(
            child: const Text('Yes', style: TextStyle(color: Colors.red)),
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      ),
    );
    if (shouldDelete == true) {
      await provider.deleteEntry(entry.id!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final diaryProvider = Provider.of<DiaryProvider>(context, listen: false);
    return Wrap(
      children: <Widget>[
        ListTile(
          leading: const Icon(Icons.edit_note, color: AppColors.primary),
          title: const Text('Edit', style: TextStyle(color: AppColors.primary)),
          onTap: () {
            Navigator.of(context).pop();
            Navigator.of(
              context,
            ).pushNamed(AppRoutes.createUpdateMemory, arguments: entry);
          },
        ),
        ListTile(
          leading: const Icon(
            Icons.delete_outline_rounded,
            color: AppColors.red,
          ),
          title: const Text('Delete', style: TextStyle(color: AppColors.red)),
          onTap: () => _showDeleteConfirmation(context, diaryProvider),
        ),
      ],
    );
  }
}
