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

  var countryList = ["india", "saudi", "uae"];
  var selectedCountry = ''.obs; // Use RxString for reactivity

  void toggleCountryContainer() {
    isCountryExpanded.value = !isCountryExpanded.value;
  }

  Future<void> saveFlagToHive(String flagPath) async {
    var box = await Hive.openBox('userBox');
    await box.put('country_flag', flagPath);
    print("Saved country flag path: $flagPath");
  }

  Future<void> updateSelectedCountry(String country) async {
    selectedCountry.value = country; // Update the selected country
  }

  Future<void> DeleteAccount(
    reason,
    BuildContext context,
  ) async {
    try {
      deleteAccountLoading(true);
      String? errorMessage = await SettingsService.deleteAccount(reason);

      if (errorMessage == null) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Account Deleted Successfully"),
            ),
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
        'OTP validation Failed',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      deleteAccountLoading(false);
    }
  }
}
