import 'package:bricksnmix/Controller/language_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LanguageController languageController = Get.put(LanguageController());

    final List<Map<String, String>> languages = [
      {'code': 'en_US', 'name': 'English', 'native': 'English'},
      {'code': 'hi_IN', 'name': 'Hindi', 'native': 'हिन्दी'},
      {'code': 'ar_SA', 'name': 'Arabic', 'native': 'العربية'},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Select Language'.tr),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        elevation: 1,
      ),
      body: Obx(
        () => ListView.builder(
          itemCount: languages.length,
          itemBuilder: (context, index) {
            final language = languages[index];
            bool isSelected = languageController.currentLanguageCode.value ==
                language['code'];

            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              elevation: isSelected ? 4 : 1,
              color: isSelected
                  ? Colors.blueAccent.withOpacity(0.1)
                  : Colors.grey.withOpacity(0.05),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: isSelected ? Colors.blueAccent : Colors.transparent,
                  width: 1.5,
                ),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: isSelected
                      ? Colors.blueAccent.withOpacity(0.2)
                      : Colors.grey.withOpacity(0.1),
                  child: Text(
                    language['code']!.toUpperCase(),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.blueAccent : Colors.grey,
                    ),
                  ),
                ),
                title: Text(
                  language['native']!,
                  style: TextStyle(
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                    fontSize: 18,
                    color: Colors.black,
                  ),
                ),
                subtitle: Text(
                  language['name']!,
                  style: const TextStyle(color: Colors.black54),
                ),
                trailing: isSelected
                    ? const Icon(Icons.check_circle, color: Colors.green)
                    : const Icon(Icons.circle_outlined, color: Colors.grey),
                onTap: () {
                  languageController.changeLanguage(language['code']!);
                  Get.snackbar(
                    'Success'.tr,
                    'Language changed successfully'.tr,
                    snackPosition: SnackPosition.BOTTOM,
                    duration: const Duration(seconds: 2),
                    backgroundColor: Colors.blueAccent.withOpacity(0.1),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
