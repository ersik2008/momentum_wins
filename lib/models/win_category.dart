class WinCategory {
  final String id;
  final String key;
  final String title;
  final String icon;
  final String color;

  WinCategory({
    required this.id,
    required this.key,
    required this.title,
    required this.icon,
    required this.color,
  });

  Map<String, dynamic> toMap() {
    return {'id': id, 'key': key, 'title': title, 'icon': icon, 'color': color};
  }

  factory WinCategory.fromMap(Map<String, dynamic> map) {
    return WinCategory(
      id: map['id'],
      key: map['key'],
      title: map['title'],
      icon: map['icon'],
      color: map['color'],
    );
  }
}
