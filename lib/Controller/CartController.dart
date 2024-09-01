import 'package:get/get.dart';

class CartController extends GetxController {
  RxBool currentStatus = false.obs;

  void changeStatus() {
    currentStatus.value = !currentStatus.value;
  }
}
