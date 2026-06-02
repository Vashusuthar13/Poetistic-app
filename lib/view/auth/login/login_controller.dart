import 'package:get/get.dart';
import 'package:poetistic/routes/app_pages.dart';

class LoginController extends GetxController {
  final isLoading = false.obs;

  void loginWithGoogle() => _login();
  void loginWithPhone() => _login();
  void loginWithEmail() => _login();

  void _login() {
    isLoading.value = true;
    Future.delayed(const Duration(milliseconds: 300), () {
      isLoading.value = false;
      Get.offAllNamed(Routes.dashboard);
    });
  }
}
