import 'package:get/get.dart';
import '../modules/home/home_controller.dart';
import '../modules/services/services_controller.dart';
import '../modules/profile/profile_controller.dart';
// Service files are initialized in `main.dart` as needed. Keep bindings focused
// on per-page controllers to avoid unnecessary global imports.

class SettingsBinding implements Bindings {
  @override
  void dependencies() {
    // Settings page is stateful, no controller needed
  }
}

class HomeBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
  }
}

class ServicesBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ServicesController>(() => ServicesController());
  }
}

class ProfileBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}

class MapBinding implements Bindings {
  @override
  void dependencies() {
    // Map controller is bound per-page
    // The controller file is in modules/home/map_controller.dart
  }
}

/// A global binding that can be used to register app-level services.
class GlobalBinding implements Bindings {
  @override
  void dependencies() {
    // Services are initialized in main(), but you may register additional
    // controllers or singletons here if needed.
    // Example (if you want to ensure they are available through Get):
    // Get.put(LocalStorageService());
  }
}
