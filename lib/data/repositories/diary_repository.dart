import '../database/database_helper.dart';
import '../models/diary_entry.dart';

class DiaryRepository {
  final DatabaseHelper _dbHelper;

  DiaryRepository({DatabaseHelper? dbHelper})
    : _dbHelper = dbHelper ?? DatabaseHelper();

  Future<List<DiaryEntry>> getEntries(int userId) {
    return _dbHelper.getEntries(userId);
  }

  Future<int> addEntry(DiaryEntry entry) {
    return _dbHelper.insertEntry(entry);
  }

  Future<int> updateEntry(DiaryEntry entry) {
    return _dbHelper.updateEntry(entry);
  }

  Future<int> deleteEntry(int id) {
    return _dbHelper.deleteEntry(id);
  }
}
