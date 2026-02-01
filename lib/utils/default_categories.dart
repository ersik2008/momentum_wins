// lib/utils/default_categories.dart
import 'package:uuid/uuid.dart';
import '../models/win_category.dart';

List<WinCategory> getDefaultCategories() {
  final uuid = const Uuid();
  return [
    WinCategory(
      id: uuid.v4(),
      key: 'study',
      title: 'Study',
      icon: '📚',
      color: '#4CAF50',
    ),
    WinCategory(
      id: uuid.v4(),
      key: 'work',
      title: 'Work',
      icon: '💼',
      color: '#2196F3',
    ),
    WinCategory(
      id: uuid.v4(),
      key: 'sport',
      title: 'Sport',
      icon: '⚽',
      color: '#F44336',
    ),
    WinCategory(
      id: uuid.v4(),
      key: 'health',
      title: 'Health',
      icon: '🍏',
      color: '#FF9800',
    ),
    WinCategory(
      id: uuid.v4(),
      key: 'hobby',
      title: 'Hobby',
      icon: '🎨',
      color: '#9C27B0',
    ),
    WinCategory(
      id: uuid.v4(),
      key: 'life',
      title: 'Life',
      icon: '❤️',
      color: '#E91E63',
    ),
  ];
}
