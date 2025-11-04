import 'package:diary_app/core/constants/app_colors.dart';
import 'package:diary_app/data/models/diary_entry.dart';
import 'package:flutter/material.dart';
import '../widgets/create_update_form.dart';

class CreateUpdateScreen extends StatelessWidget {
  final DiaryEntry? entry;
  const CreateUpdateScreen({super.key, this.entry});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: TextButton.icon(
          icon: const Icon(Icons.arrow_back_sharp, color: AppColors.primary),
          label: const Text(
            'Back',
            style: TextStyle(fontSize: 18, color: AppColors.primary),
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        leadingWidth: 100,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24.0, 0, 24.0, 20.0),
        child: CreateUpdateForm(entry: entry),
      ),
    );
  }
}
