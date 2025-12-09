import 'package:hive_flutter/hive_flutter.dart';

class LocalStorageService {
  static const String boxName = 'appBox';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(boxName);
  }

  static Box<dynamic> get box => Hive.box(boxName);

  static Future<void> write(String key, dynamic value) async {
    await box.put(key, value);
  }

  static T? read<T>(String key) {
    return box.get(key) as T?;
  }

  static Future<void> delete(String key) async {
    await box.delete(key);
  }
}
