import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class LanguageController extends GetxController {
  RxString currentLanguage = 'English'.obs;
  RxString currentLanguageCode = 'en'.obs;

  @override
  void onInit() {
    super.onInit();
    loadSavedLanguage();
  }

  // Load saved language from Hive
  Future<void> loadSavedLanguage() async {
    final box = Hive.box('userBox');
    String savedLang = box.get('language_code', defaultValue: 'en');
    changeLanguage(savedLang);
  }

  // Change language
  void changeLanguage(String languageCode) async {
    Locale locale;
    String languageName;

    switch (languageCode) {
      case 'hi':
        locale = const Locale('hi', 'IN');
        languageName = 'हिन्दी';
        currentLanguageCode.value = 'hi';
        break;
      case 'ar':
        locale = const Locale('ar', 'SA');
        languageName = 'العربية';
        currentLanguageCode.value = 'ar';
        break;
      case 'en':
      default:
        locale = const Locale('en', 'US');
        languageName = 'English';
        currentLanguageCode.value = 'en';
        break;
    }

    currentLanguage.value = languageName;
    Get.updateLocale(locale);

    // Save to Hive
    final box = Hive.box('userBox');
    await box.put('language_code', languageCode);

    print('✅ Language changed to: $languageName (${locale.toString()})');
  }

  // Get language display name
  String getLanguageName(String code) {
    switch (code) {
      case 'hi':
        return 'हिन्दी';
      case 'ar':
        return 'العربية';
      default:
        return 'English';
    }
  }
}
