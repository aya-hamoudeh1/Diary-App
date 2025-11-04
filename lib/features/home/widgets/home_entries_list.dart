import 'package:diary_app/core/router/app_router.dart';
import 'package:diary_app/features/diary/providers/diary_provider.dart';
import 'package:diary_app/features/diary/widgets/memory_list_item.dart';
import 'package:flutter/material.dart';

class HomeEntriesList extends StatelessWidget {
  final DiaryProvider diaryProvider;

  const HomeEntriesList({super.key, required this.diaryProvider});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8.0),
      itemCount: diaryProvider.entries.length,
      itemBuilder: (context, index) {
        final entry = diaryProvider.entries[index];
        return MemoryListItem(
          entry: entry,
          onTap: () {
            Navigator.of(
              context,
            ).pushNamed(AppRoutes.viewMemory, arguments: entry.id);
          },
        );
      },
    );
  }
}
