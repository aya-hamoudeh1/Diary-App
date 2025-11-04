import 'package:flutter/material.dart';
import '../../../data/models/diary_entry.dart';
import '../../../data/repositories/diary_repository.dart';
import '../../auth/providers/auth_provider.dart';

class DiaryProvider with ChangeNotifier {
  List<DiaryEntry> _entries = [];
  final DiaryRepository _repository = DiaryRepository();
  bool _isLoading = false;
  final AuthProvider authProvider;

  List<DiaryEntry> get entries => _entries;
  bool get isLoading => _isLoading;

  DiaryProvider({required this.authProvider}) {
    if (authProvider.currentUserId != null) {
    fetchEntries();
  }}

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }


  Future<void> fetchEntries() async {
    if (authProvider.currentUserId == null) return;
    _setLoading(true);
    _entries = await _repository.getEntries(authProvider.currentUserId!);
    _setLoading(false);
  }

  Future<void> addEntry(DiaryEntry entry) async {
    _setLoading(true);
    final newId = await _repository.addEntry(entry);

    final newEntry = DiaryEntry(
      id: newId,
      userId: authProvider.currentUserId!,
      title: entry.title,
      content: entry.content,
      date: entry.date,
    );

    _entries.insert(0, newEntry);
    _setLoading(false);
  }

  Future<void> saveEntry(DiaryEntry entry) async {
    if (entry.id != null) {
      await updateEntry(entry);
    } else {
      await addEntry(entry);
    }
  }

  Future<void> updateEntry(DiaryEntry entry) async {
    _setLoading(true);
    await _repository.updateEntry(entry);

    final index = _entries.indexWhere((e) => e.id == entry.id);
    if (index != -1) {
      _entries[index] = entry;
    }
    _setLoading(false);
  }

  Future<void> deleteEntry(int id) async {
    await _repository.deleteEntry(id);

    _entries.removeWhere((entry) => entry.id == id);
    notifyListeners();
  }

  void clearEntries() {
    _entries = [];
    notifyListeners();
  }
}
