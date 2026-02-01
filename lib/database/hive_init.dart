import 'package:hive_flutter/hive_flutter.dart';

Future<void> initHive() async {
  await Hive.initFlutter();

  // Открываем обычные Box (не типизированные)
  await Hive.openBox('wins_box'); // для List<Map>
  await Hive.openBox('categories_box'); // для List<Map>
  await Hive.openBox('settings_box'); // для userId и т.д.
}
