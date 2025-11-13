import 'package:bricksnmix/Controller/home_controller/LocationController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/services/settings_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

class SettingsController extends GetxController {
  RxBool isCountryExpanded = false.obs;
  var deleteAccountLoading = false.obs;

  var countryList = ["India", "Saudi Arabia", "UAE"];
  var selectedCountry = ''.obs;
  var languageList = ["English", "Arabic", "Hindi"];
  var selectedLanguage = ''.obs;

  // Hive box for saving preferences
  final _languageBox = Hive.box('userBox');

  // ✅ Use the unified LocationSupplierController
  LocationSupplierController get locationSupplierController {
    try {
      return Get.find<LocationSupplierController>();
    } catch (e) {
      // If not found, create and inject it
      return Get.put(LocationSupplierController(), permanent: true);
    }
  }

  @override
  void onInit() {
    super.onInit();
    selectedLanguage.value =
        _languageBox.get('language', defaultValue: 'English');
    selectedCountry.value = _languageBox.get('country', defaultValue: '');

    // Sync with location controller
    if (selectedCountry.value.isNotEmpty) {
      locationSupplierController.selectedCountry.value = selectedCountry.value;
    }
  }

  void toggleCountryContainer() {
    isCountryExpanded.value = !isCountryExpanded.value;
  }

  Future<void> saveFlagToHive(String flagPath) async {
    var box = await Hive.openBox('userBox');
    await box.put('country_flag', flagPath);
  }

  /// ✅ Updates country and verifies location
  Future<void> updateSelectedCountry(String country) async {
    selectedCountry.value = country;
    var box = await Hive.openBox('userBox');
    await box.put('country', country);

    try {
      // Step 1: Trigger country verification in LocationSupplierController
      await locationSupplierController.handleCountryChange(country);

      // Step 2: LocationSupplierController handles everything:
      // - Checks if user is in selected country
      // - If YES → fetches nearby suppliers
      // - If NO → clears suppliers and shows snackbar

      print("✅ Country updated to: $country");
      print(
          "📍 User is in: ${locationSupplierController.currentCountry.value}");
      print(
          "🔍 Country match: ${locationSupplierController.isInsideSelectedCountry.value}");
    } catch (e) {
      debugPrint('❌ Country update failed: $e');

      // Show error to user
      Get.snackbar(
        'Error',
        'Failed to update country settings. Please try again.',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// ✅ Handles language switching globally with GetX + Hive
  void changeLanguage(String language) async {
    selectedLanguage.value = language;

    String langCode;
    if (language == "English") {
      langCode = 'en';
    } else if (language == "Hindi") {
      langCode = 'hi';
    } else {
      langCode = 'ar';
    }

    await _languageBox.put('language', language);
    Get.updateLocale(Locale(langCode));

    Get.snackbar(
      'Success',
      'Language changed to $language',
      backgroundColor: Appcolors.tealblue.withOpacity(0.8),
      colorText: Appcolors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  /// ✅ Handles account deletion flow
  Future<void> DeleteAccount(String reason, BuildContext context) async {
    try {
      deleteAccountLoading(true);
      String? errorMessage = await SettingsService.deleteAccount(reason);

      if (errorMessage == null) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Account Deleted Successfully")),
          );
        }
        await deleteToken();
        await deleteUserType();
        await storeLoginStatus(false);
        SystemNavigator.pop();
      } else {
        Get.snackbar(
          'Error',
          errorMessage,
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Account deletion failed',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      deleteAccountLoading(false);
    }
  }
}
