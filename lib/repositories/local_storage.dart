import 'package:hive_flutter/hive_flutter.dart';
import '../models/local_win.dart';
import '../models/win_category.dart';

class LocalStorage {
  static const String winsKey = 'all_wins';
  static const String categoriesKey = 'all_categories';

  final Box winsBox = Hive.box('wins_box');
  final Box categoriesBox = Hive.box('categories_box');

  // Wins
  List<LocalWin> getAllWins() {
    final List<dynamic> rawList = winsBox.get(
      winsKey,
      defaultValue: <dynamic>[],
    );
    return rawList
        .map((e) => LocalWin.fromMap(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveWins(List<LocalWin> wins) async {
    final List<Map<String, dynamic>> mapped = wins
        .map((w) => w.toMap())
        .toList();
    await winsBox.put(winsKey, mapped);
  }

  // Categories
  List<WinCategory> getAllCategories() {
    final List<dynamic> rawList = categoriesBox.get(
      categoriesKey,
      defaultValue: <dynamic>[],
    );
    return rawList
        .map((e) => WinCategory.fromMap(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveCategories(List<WinCategory> categories) async {
    final List<Map<String, dynamic>> mapped = categories
        .map((c) => c.toMap())
        .toList();
    await categoriesBox.put(categoriesKey, mapped);
  }
}
