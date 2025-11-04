import 'package:diary_app/core/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../diary/providers/diary_provider.dart';
import '../widgets/home_empty_state.dart';
import '../widgets/home_entries_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(),
      body: Consumer<DiaryProvider>(
        builder: (context, diaryProvider, child) {
          if (diaryProvider.entries.isEmpty) {
            return const HomeEmptyState();
          }
          return HomeEntriesList(diaryProvider: diaryProvider);
        },
      ),
    );
  }
}
