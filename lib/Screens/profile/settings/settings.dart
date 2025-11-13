import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/profile_controller/SettingsController.dart';
import 'package:bricksnmix/Screens/profile/settings/deleteAccount.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsController settingsController = Get.put(SettingsController());
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Appcolors.black,
          ),
          onPressed: () {
            Get.back();
          },
        ),
        title: Text(
          "Settings".tr,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(() {
          return Column(
            children: [
              _buildSettingsTile(
                "Country".tr,
                settingsController.selectedCountry.value.isEmpty
                    ? "Select Country"
                    : settingsController.selectedCountry.value,
                onTap: showCountryDropdown,
              ),
              _buildDivider(),
              Obx(() {
                return _buildSettingsTile(
                  "Language".tr,
                  settingsController.selectedLanguage.value,
                  onTap: () => showLanguageSelection(context),
                );
              }),
              _buildDivider(),
              // _buildSettingsTile("Currency".tr, "Rupee"),
              // _buildDivider(),
              // _buildSettingsTile("De-activate my Account".tr, ""),
              // _buildDivider(),
              _buildSettingsTile("Delete Account".tr, "",
                  onTap: () => Get.to(() => const DeleteAccountScreen())),
              _buildDivider(),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildSettingsTile(String title, String value, {VoidCallback? onTap}) {
    bool isAccountAction =
        title == "De-activate my Account" || title == "Delete Account";

    return ListTile(
      title: Text(title,
          style: const TextStyle(
              fontWeight: FontWeight.w900, color: Appcolors.black)),
      trailing: isAccountAction
          ? const Icon(Icons.chevron_right, color: Appcolors.grey)
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      value,
                      style: const TextStyle(color: Appcolors.grey),
                    ),
                    const SizedBox(height: 2),
                    Container(
                      width: 40,
                      height: 1,
                      color: Appcolors.grey,
                    ),
                  ],
                ),
                const SizedBox(width: 5),
                const Icon(Icons.chevron_right, color: Appcolors.grey),
              ],
            ),
      onTap: onTap,
    );
  }
}

Widget _buildDivider() {
  return const Divider(height: 2, thickness: 1, indent: 16, endIndent: 16);
}

/// COUNTRY DROPDOWN
void showCountryDropdown() async {
  final SettingsController settingsController = Get.put(SettingsController());
  final AccessController accessController = Get.put(AccessController());

  final Map<String, String> countries = {
    "India": Assets.indiaFlag,
    "Saudi Arabia": Assets.saudiArabiaFlag,
    "United Arab Emirates(UAE)": Assets.unitedarabemiratesFlag,
  };

  String selectedCountry = settingsController.selectedCountry.value.isEmpty
      ? countries.keys.first
      : settingsController.selectedCountry.value;

  Get.bottomSheet(
    SafeArea(
      top: false, // keep top tight, only care about bottom
      child: Container(
        padding:
            const EdgeInsets.fromLTRB(16, 16, 16, 40), // 👈 bottom space added
        decoration: const BoxDecoration(
          color: Appcolors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Select Country",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            DropdownButton<String>(
              isExpanded: true,
              value: selectedCountry,
              onChanged: (String? newValue) {
                if (newValue != null) {
                  String selectedFlag = countries[newValue]!;
                  settingsController.saveFlagToHive(selectedFlag);
                  settingsController.updateSelectedCountry(newValue);
                  accessController.selectedFlag.value = selectedFlag;
                  Get.back();
                }
              },
              items: countries.entries.map((entry) {
                return DropdownMenuItem<String>(
                  value: entry.key,
                  child: Row(
                    children: [
                      Image.asset(entry.value, width: 40, height: 30),
                      const SizedBox(width: 10),
                      Text(entry.key),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    ),
    isScrollControlled: true, // 👈 allows full height & safe insets
  );
}

/// LANGUAGE DROPDOWN
void showLanguageSelection(BuildContext context) {
  final SettingsController settingsController = Get.find();

  Get.bottomSheet(
    Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Select Language".tr,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ...settingsController.languageList.map((lang) {
            return Obx(() => ListTile(
                  title: Text(lang),
                  trailing: settingsController.selectedLanguage.value == lang
                      ? const Icon(Icons.check, color: Appcolors.blueAccent)
                      : null,
                  onTap: () {
                    settingsController.changeLanguage(lang);
                    Get.back();
                  },
                ));
          }),
        ],
      ),
    ),
  );
}
