import 'package:bricksnmix/Controller/profile_controller/SettingsController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DeleteAccountScreen extends StatelessWidget {
  const DeleteAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final SettingsController settingsController = Get.put(SettingsController());
    final TextEditingController reasonController = TextEditingController();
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
          "Delete Account",
          style: TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Deleting your account is a permanent action and cannot be undone. Before proceeding, please read the following carefully:',
                style: TextStyle(fontSize: 14, color: Appcolors.textGrey),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 16),
              const Text(
                'What Happens When You Delete Your Account?',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                '✅ All your personal data, preferences, and history will be permanently erased.',
                style: TextStyle(fontSize: 14, color: Appcolors.textGrey),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 8),
              const Text(
                '✅ You will lose access to your account and any saved information.',
                style: TextStyle(fontSize: 14, color: Appcolors.textGrey),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 8),
              const Text(
                '✅ If you wish to use our services in the future, you will need to create a new account from scratch.',
                style: TextStyle(fontSize: 14, color: Appcolors.textGrey),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 16),
              const Text(
                'We’d Love to Hear Your Feedback!',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Before proceeding, please let us know why you’re deleting your account. Your feedback helps us improve our services.',
                style: TextStyle(fontSize: 14, color: Appcolors.textGrey),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 8),
              const Text(
                '🔹 Why are you deleting your account? (This field is required)',
                style: TextStyle(fontSize: 14, color: Appcolors.textGrey),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 8),
              const Text(
                '📌 Example reasons:',
                style: TextStyle(fontSize: 14, color: Appcolors.textGrey),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 8),
              buildBulletPoint("I no longer need the service."),
              const SizedBox(height: 8),
              buildBulletPoint("I am facing technical issues."),
              const SizedBox(height: 8),
              buildBulletPoint("I am concerned about privacy."),
              const SizedBox(height: 8),
              buildBulletPoint("I found an alternative service."),
              const SizedBox(height: 8),
              buildBulletPoint("Other (please specify)."),
              const SizedBox(height: 8),
              Form(
                key: formKey,
                child: TextFormField(
                  controller: reasonController,
                  maxLines: 5,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please fill your reason';
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'This Action is Irreversible',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Once you delete your account, all your data will be removed from our system, and we cannot recover it.',
                style: TextStyle(fontSize: 14, color: Appcolors.textGrey),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 8),
              const Text(
                'Do you still wish to continue?',
                style: TextStyle(fontSize: 14, color: Appcolors.textGrey),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: Obx(
                  () => ElevatedButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        settingsController.DeleteAccount(
                          reasonController.text,
                          context,
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: const BorderSide(color: Appcolors.red),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    child: settingsController.deleteAccountLoading.isTrue
                        ? const CircularProgressIndicator()
                        : const Text(
                            'Delete Account',
                            style: TextStyle(
                              color: Appcolors.red,
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                            ),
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

  Widget buildBulletPoint(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.arrow_right, color: Colors.black, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 14, color: Appcolors.textGrey),
          ),
        ),
      ],
    );
  }
}
