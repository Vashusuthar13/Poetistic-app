import 'package:get/get.dart';

class AppDrawerController extends GetxController {
  final selectedItem = 0.obs;

  void selectItem(int index) => selectedItem.value = index;
}
