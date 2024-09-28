import 'package:get/get.dart';

class Addresscontroller extends GetxController {
  var selectedAddressIndex = 0.obs; 

  void selectAddress(int index) {
    selectedAddressIndex.value = index;
  }
}
