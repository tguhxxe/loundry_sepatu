import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeService extends GetxService {
  final RxBool isDarkMode = false.obs;

  static const String _key = 'isDarkMode';

  ThemeService();

  Future<ThemeService> init() async {
    final prefs = await SharedPreferences.getInstance();
    isDarkMode.value = prefs.getBool(_key) ?? false;
    return this;
  }

  Future<void> toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    isDarkMode.value = !isDarkMode.value;
    await prefs.setBool(_key, isDarkMode.value);
  }
}
