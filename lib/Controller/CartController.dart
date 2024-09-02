import 'package:get/get.dart';

class CartController extends GetxController {
  RxBool currentStatus = false.obs;
  var cartCount = 1.obs;

  void changeStatus() {
    currentStatus.value = !currentStatus.value;
  }


  void increaseCount() {
    cartCount++;
  }

  void decreaseCount() {
    cartCount > 1 ? cartCount-- : null;
  }
}
