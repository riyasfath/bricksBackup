import 'package:get/get.dart';

class SettingsController extends GetxController {
  RxBool isCountryExpanded = false.obs;
  var countryList = ["india", "saudi", "uae"];

  void toggleCountryContainer() {
    isCountryExpanded.value = !isCountryExpanded.value;
  }
}
