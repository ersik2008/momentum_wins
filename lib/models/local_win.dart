// lib/models/local_win.dart
class LocalWin {
  final String id;
  final String text;
  final String categoryId;
  final DateTime winDate;
  bool isSynced; // ← УБРАЛ final

  LocalWin({
    required this.id,
    required this.text,
    required this.categoryId,
    required this.winDate,
    this.isSynced = false, // ← дефолт false
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'text': text,
      'categoryId': categoryId,
      'winDate': winDate.toIso8601String(),
      'isSynced': isSynced,
    };
  }

  factory LocalWin.fromMap(Map<String, dynamic> map) {
    return LocalWin(
      id: map['id'],
      text: map['text'],
      categoryId: map['categoryId'],
      winDate: DateTime.parse(map['winDate']),
      isSynced: map['isSynced'] ?? false,
    );
  }
}
