import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CommunicationPreferenceController extends GetxController {
  var email = true.obs;
  var whatsapp = false.obs;

  late Box box;

  @override
  void onInit() {
    super.onInit();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    box = await Hive.openBox('communicationPreferences');
    email.value = box.get('email', defaultValue: true);
    whatsapp.value = box.get('whatsapp', defaultValue: false);
  }

  Future<void> savePreferences() async {
    await box.put('email', email.value);
    await box.put('whatsapp', whatsapp.value);

    Get.snackbar(
      "Preferences Saved",
      "Your communication preferences have been updated.",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.shade600,
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
      duration: const Duration(seconds: 2),
    );
  }

  void toggleEmail() => email.value = !email.value;
  void toggleWhatsapp() => whatsapp.value = !whatsapp.value;
}

class CommunicationPreferencePage extends StatelessWidget {
  const CommunicationPreferencePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CommunicationPreferenceController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Communication Preferences"),
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(
          () => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "How would you like to hear from us?",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 20),

              // Email Preference Card
              _buildPreferenceCard(
                icon: const Icon(Icons.email_outlined,
                    color: Colors.blueAccent, size: 28),
                title: "Email Updates",
                subtitle: "Get order updates, offers, and newsletters",
                selected: controller.email.value,
                onTap: controller.toggleEmail,
              ),

              // WhatsApp Preference Card
              _buildPreferenceCard(
                icon: const FaIcon(FontAwesomeIcons.whatsapp,
                    color: Colors.green, size: 28),
                title: "WhatsApp Messages",
                subtitle: "Receive alerts and promotions on WhatsApp",
                selected: controller.whatsapp.value,
                onTap: controller.toggleWhatsapp,
              ),

              const SizedBox(height: 40),

              // Save Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: controller.savePreferences,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Appcolors.forestGreen,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Save Preferences",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPreferenceCard({
    required Widget icon,
    required String title,
    required String subtitle,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 1,
        margin: const EdgeInsets.symmetric(vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Container(
          decoration: BoxDecoration(
            color: selected ? Appcolors.forestGreen.withOpacity(0.1) : null,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? Appcolors.forestGreen : Colors.grey.shade300,
              width: 1.2,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              icon,
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              if (selected)
                const Icon(Icons.check_circle, color: Colors.green, size: 26)
              else
                const Icon(Icons.circle_outlined, color: Colors.grey, size: 26),
            ],
          ),
        ),
      ),
    );
  }
}
