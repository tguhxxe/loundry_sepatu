import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/theme_service.dart';

class ThemeToggle extends StatelessWidget {
  const ThemeToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeService themeService = Get.find();

    return Obx(() {
      return SwitchListTile(
        title: const Text('Dark Mode'),
        value: themeService.isDarkMode.value,
        onChanged: (_) async => await themeService.toggleTheme(),
      );
    });
  }
}
