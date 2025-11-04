import 'package:diary_app/core/constants/app_colors.dart';
import 'package:diary_app/data/models/diary_entry.dart';
import 'package:diary_app/features/diary/providers/diary_provider.dart';
import 'package:diary_app/features/diary/widgets/memory_app_bar.dart';
import 'package:diary_app/features/diary/widgets/memory_header.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/memory_content.dart';
import '../widgets/memory_options_bottom_sheet.dart';

class MemorySingleScreen extends StatefulWidget {
  final int entryId;
  const MemorySingleScreen({super.key, required this.entryId});

  @override
  State<MemorySingleScreen> createState() => _MemorySingleScreenState();
}

class _MemorySingleScreenState extends State<MemorySingleScreen> {
  void _showOptions(BuildContext context, DiaryEntry entry) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return MemoryOptionsBottomSheet(entry: entry);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DiaryProvider>(
      builder: (context, diaryProvider, child) {
        final entry = diaryProvider.entries.firstWhere(
          (e) => e.id == widget.entryId,
          orElse: () => DiaryEntry(
            id: -1,
            userId: 0,
            title: 'Deleted',
            content: 'This memory was deleted',
            date: DateTime.now(),
          ),
        );
        if (entry.id == -1) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              Navigator.of(context).pop();
            }
          });
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: MemoryAppBar(
            onShowOptions: () => _showOptions(context, entry),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 16.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MemoryHeader(title: entry.title, date: entry.date),
                const SizedBox(height: 24),
                MemoryContent(content: entry.content),
              ],
            ),
          ),
        );
      },
    );
  }
}
