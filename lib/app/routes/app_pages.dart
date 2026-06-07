


import 'package:get/get.dart';
import '../../modules/auth/view/screens/auth_gate_screen.dart';
import '../../modules/auth/view/screens/login_screen.dart';
import '../../modules/home/view/screens/home_screen.dart';
import 'app_routes.dart';


class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.authGate,
      page: () => const AuthGatePage(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginPage(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
    ),
  ];
}