// lib/providers/app_provider.dart
import 'package:flutter/material.dart';
import 'package:momentum_mini_wins/utils/default_categories.dart';
import 'package:uuid/uuid.dart';

import '../repositories/local_storage.dart';
import '../models/local_win.dart';
import '../models/win_category.dart';

class AppProvider extends ChangeNotifier {
  final LocalStorage _storage = LocalStorage();
  final Uuid _uuid = const Uuid();

  List<LocalWin> wins = [];
  List<WinCategory> categories = [];
  int streak = 0;

  Future<void> _loadCategories() async {
    categories = _storage.getAllCategories();
    if (categories.isEmpty) {
      categories = getDefaultCategories(); // ← теперь общая функция
      await _storage.saveCategories(categories);
    }
  }

  String get insightText {
    if (streak == 0) {
      return 'Start small. One win is enough for today.';
    } else if (streak < 3) {
      return 'Nice start. Keep the momentum.';
    } else if (streak < 7) {
      return 'You are building consistency.';
    } else {
      return 'This is real momentum 🔥';
    }
  }

  List<WinCategory> _defaultCategories() {
    return [
      WinCategory(
        id: _uuid.v4(),
        key: 'study',
        title: 'Study',
        icon: '📚',
        color: '#4CAF50',
      ),
      WinCategory(
        id: _uuid.v4(),
        key: 'work',
        title: 'Work',
        icon: '💼',
        color: '#2196F3',
      ),
      WinCategory(
        id: _uuid.v4(),
        key: 'sport',
        title: 'Sport',
        icon: '⚽',
        color: '#F44336',
      ),
      WinCategory(
        id: _uuid.v4(),
        key: 'health',
        title: 'Health',
        icon: '🍏',
        color: '#FF9800',
      ),
      WinCategory(
        id: _uuid.v4(),
        key: 'hobby',
        title: 'Hobby',
        icon: '🎨',
        color: '#9C27B0',
      ),
      WinCategory(
        id: _uuid.v4(),
        key: 'life',
        title: 'Life',
        icon: '❤️',
        color: '#E91E63',
      ),
    ];
  }

  Future<void> _loadWins() async {
    wins = _storage.getAllWins();
  }

  Future<void> addWin(String text, String categoryId) async {
    final today = DateTime.now();
    final newWin = LocalWin(
      id: _uuid.v4(),
      text: text.trim(),
      categoryId: categoryId,
      winDate: DateTime(today.year, today.month, today.day),
      isSynced: false,
    );

    wins.add(newWin);
    await _storage.saveWins(wins);
    _calculateStats();
    notifyListeners();
  }

  void _calculateStats() {
    final dates = wins.map((w) => w.winDate).toSet();
    streak = _calculateStreak(dates);
  }

  int _calculateStreak(Set<DateTime> dates) {
    int count = 0;
    DateTime current = DateTime.now();
    while (true) {
      final day = DateTime(current.year, current.month, current.day);
      if (!dates.contains(day)) break;
      count++;
      current = current.subtract(const Duration(days: 1));
    }
    return count;
  }
}
