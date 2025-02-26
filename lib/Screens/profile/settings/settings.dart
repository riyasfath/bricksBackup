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
        title: const Text(
          "Settings",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildSettingsTile("Country", "India"),
            _buildDivider(),
            _buildSettingsTile("Language", "English"),
            _buildDivider(),
            _buildSettingsTile("Currency", "Rupee"),
            _buildDivider(),
            _buildSettingsTile("De-activate my Account", ""),
            _buildDivider(),
            _buildSettingsTile("Delete Account", ""),
            _buildDivider(),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsTile(String title, String value) {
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
                      style: const TextStyle(
                        color: Appcolors.grey,
                      ),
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
      onTap: () {
        if (title == "Delete Account") {
          Get.to(() => const DeleteAccountScreen());
        }
        if (title == "Country") {
          showCountryDropdown();
        }
      },
    );
  }
}

Widget _buildDivider() {
  return const Divider(height: 1, thickness: 1, indent: 16, endIndent: 16);
}

void showCountryDropdown() {
  final SettingsController settingsController = Get.put(SettingsController());
  final AccessController accessController = Get.put(AccessController());
  final List<String> countryFlags = [
    Assets.indianFlag,
    Assets.qatarFlag,
    Assets.brazilFlag,
  ];

  String selectedFlag = countryFlags.first; // Default selection

  Get.bottomSheet(
    StatefulBuilder(
      builder: (context, setState) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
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
                value: selectedFlag,
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    setState(() {
                      selectedFlag = newValue;
                    });
                    settingsController.saveFlagToHive(newValue);
                    accessController.loadFlag();
                    Get.back();
                  }
                },
                items: countryFlags
                    .map<DropdownMenuItem<String>>(
                      (String flag) => DropdownMenuItem<String>(
                        value: flag,
                        child: Image.asset(flag, width: 40, height: 30),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        );
      },
    ),
  );
}
