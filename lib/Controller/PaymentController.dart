import 'package:get/get.dart';

class PaymentController extends GetxController {
  var selectedValue = 0.obs;

  void updateRadioButton( value) {
    print(value);
    selectedValue(value);
  }
}