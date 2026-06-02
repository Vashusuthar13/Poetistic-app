import 'package:get/get.dart';
import 'package:poetistic/view/auth/login/login_binding.dart';
import 'package:poetistic/view/auth/login/login_screen.dart';
import 'package:poetistic/view/dashboard/dashboard_binding.dart';
import 'package:poetistic/view/dashboard/dashboard_screen.dart';

part 'app_routes.dart';

class AppPages {
  static const initial = Routes.login;

  static final routes = [
    GetPage(
      name: Routes.login,
      page: () => const LoginScreen(),
      binding: LoginBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 400),
    ),
    GetPage(
      name: Routes.dashboard,
      page: () => const DashboardScreen(),
      binding: DashboardBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 600),
    ),
  ];
}
