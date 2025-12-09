import 'package:get/get.dart';
import '../modules/home/home_view.dart';
import '../modules/home/map_view.dart';
import '../modules/services/services_view.dart';
import '../modules/profile/profile_view.dart';
import '../modules/account/account_view.dart';
import '../modules/settings/settings_view.dart';
import '../modules/auth/login_view.dart';
import '../modules/auth/signup_view.dart';
import 'app_bindings.dart';
import 'auth_bindings.dart';

class AppPages {
  static const initial = '/login';

  static final routes = [
    GetPage(
      name: '/login',
      page: () => const LoginView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: '/signup',
      page: () => const SignupView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: '/home',
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: '/map',
      page: () => const MapView(),
      binding: MapBinding(),
    ),
    GetPage(
      name: '/services',
      page: () => const ServicesView(),
      binding: ServicesBinding(),
    ),
    GetPage(
      name: '/profile',
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: '/account',
      page: () => const AccountView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: '/settings',
      page: () => const SettingsView(),
      binding: SettingsBinding(),
    ),
  ];
}
