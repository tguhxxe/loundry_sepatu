import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'core/app_pages.dart';
import 'core/theme.dart';
import 'shared/services/theme_service.dart';
import 'shared/services/local_storage_service.dart';
import 'shared/services/supabase_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment variables (untuk Supabase keys)
  try {
    await dotenv.load();
  } catch (e) {
    debugPrint('⚠️ Warning: Could not load .env file: $e');
  }

  // Inisialisasi Hive (local storage)
  await LocalStorageService.init();
  debugPrint('✓ Hive initialized');

  // Inisialisasi Supabase (cloud)
  final supabaseUrl = dotenv.env['SUPABASE_URL'] ?? '';
  final supabaseAnonKey = dotenv.env['SUPABASE_ANON_KEY'] ?? '';

  if (supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty) {
    await SupabaseService.init(url: supabaseUrl, anonKey: supabaseAnonKey);
    debugPrint('✓ Supabase initialized');
  } else {
    debugPrint('⚠️ Supabase keys not found in .env - running in local mode');
  }

  // Inisialisasi ThemeService (persisted theme preference)
  await Get.putAsync(() => ThemeService().init());
  debugPrint('✓ ThemeService initialized');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeService themeService = Get.find();

    return Obx(() {
      return GetMaterialApp(
        title: 'Shining Clean - Performance Experiments',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode:
            themeService.isDarkMode.value ? ThemeMode.dark : ThemeMode.light,
        initialRoute: AppPages.initial,
        getPages: AppPages.routes,
        debugShowCheckedModeBanner: false,
      );
    });
  }
}
