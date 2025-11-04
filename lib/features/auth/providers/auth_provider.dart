import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../data/database/database_helper.dart';

enum AuthStatus { idle, loading, success, error }

class AuthProvider extends ChangeNotifier {
  bool _isLoading = false;
  AuthStatus _updateStatus = AuthStatus.idle;
  String? _errorMessage;
  final DatabaseHelper _dbHelper = DatabaseHelper();
  int? currentUserId;

  bool get isLoading => _isLoading;
  AuthStatus get updateStatus => _updateStatus;
  String? get errorMessage => _errorMessage;

  String username = '';
  String email = '';

  AuthProvider() {
    loadUserData();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setUpdateStatus(AuthStatus status, {String? message}) {
    _updateStatus = status;
    _errorMessage = message;
    notifyListeners();
  }

  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final storedUserId = prefs.getInt('userId');
    if (storedUserId == null) {
      username = '';
      email = '';
      currentUserId = null;
      notifyListeners();
      return;
    }
    currentUserId = storedUserId;

    final userMap = await _dbHelper.getUserById(currentUserId!);

    if (userMap != null) {
      username = userMap['username'] ?? 'N/A';
      email = userMap['email'] ?? 'N/A';
    } else {
      username = '';
      email = '';
    }
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    _setLoading(true);
    final user = await _dbHelper.getUser(email, password);
    _setLoading(false);

    if (user != null) {
      log('Login successful for: $email');
      final prefs = await SharedPreferences.getInstance();
      currentUserId = user['id'];
      await prefs.setBool('isLoggedIn', true);
      await prefs.setInt('userId', currentUserId!);
      await loadUserData();
      return true;
    } else {
      log('Login failed: Invalid credentials');
      return false;
    }
  }

  Future<void> signup(String username, String email, String password) async {
    _setLoading(true);
    try {
      final newUserId = await _dbHelper.createUser(username, email, password);
      final prefs = await SharedPreferences.getInstance();
      currentUserId = newUserId;
      await prefs.setBool('isLoggedIn', true);
      await prefs.setInt('userId', currentUserId!);
      await loadUserData();
    } catch (e) {
      log("Signup failed: $e");
    }
    _setLoading(false);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('isLoggedIn');
    await prefs.remove('userId');
    currentUserId = null;
    username = '';
    email = '';
    notifyListeners();
  }

  Future<void> updateUsername(String newUsername) async {
    _setUpdateStatus(AuthStatus.loading);
    if (currentUserId == null) {
      _setUpdateStatus(AuthStatus.error, message: 'No user logged in.');
      return;
    }
    await _dbHelper.updateUser(currentUserId!, {'username': newUsername});
    await loadUserData();
    _setUpdateStatus(AuthStatus.success);
  }

  Future<void> updateEmail(String newEmail) async {
    _setUpdateStatus(AuthStatus.loading);
    if (currentUserId == null) {
      _setUpdateStatus(AuthStatus.error, message: 'No user logged in.');
      return;
    }

    await _dbHelper.updateUser(currentUserId!, {'email': newEmail});
    await loadUserData();
    _setUpdateStatus(AuthStatus.success);
  }

  Future<void> updatePassword(String oldPassword, String newPassword) async {
    _setUpdateStatus(AuthStatus.loading);
    if (currentUserId == null) {
      _setUpdateStatus(AuthStatus.error, message: 'No user logged in.');
      return;
    }
    final user = await _dbHelper.getUserById(currentUserId!);
    if (user == null || user['password'] != oldPassword) {
      _setUpdateStatus(
        AuthStatus.error,
        message: 'Old password does not match.',
      );
      return;
    }
    await _dbHelper.updateUser(currentUserId!, {'password': newPassword});
    _setUpdateStatus(AuthStatus.success);
  }

  void resetUpdateStatus() {
    _updateStatus = AuthStatus.idle;
    notifyListeners();
  }
}
