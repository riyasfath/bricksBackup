import 'package:get/get.dart';
import 'package:hive/hive.dart';

class SettingsController extends GetxController {
  RxBool isCountryExpanded = false.obs;
  var countryList = ["india", "saudi", "uae"];

  void toggleCountryContainer() {
    isCountryExpanded.value = !isCountryExpanded.value;
  }

  Future<void> saveFlagToHive(String flagPath) async {
    var box = await Hive.openBox('userBox');
    await box.put('country_flag', flagPath);
    print("Saved country flag path: $flagPath");
  }
}
