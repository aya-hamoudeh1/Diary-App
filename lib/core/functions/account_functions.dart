import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';

import '../../data/database/database_helper.dart';

Future<void> performFullAccountDeletion() async {
  log("--- PERFORMING FULL ACCOUNT DELETION ---");

  final dbHelper = DatabaseHelper();
  await dbHelper.clearAllData();

  final prefs = await SharedPreferences.getInstance();
  await prefs.clear();
  log("Account data cleared successfully.");
}
