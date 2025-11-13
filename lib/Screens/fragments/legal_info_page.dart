import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class LegalInfoPage extends StatelessWidget {
  const LegalInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Legal Info'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionTitle('Terms & Conditions'),
              _sectionText(
                'By using this application, you agree to comply with our terms and conditions. '
                'You must provide accurate information and use the app in a lawful manner. '
                'We reserve the right to modify or update these terms at any time.',
              ),
              const SizedBox(height: 16),
              _sectionTitle('Privacy Policy'),
              _sectionText(
                'We are committed to protecting your personal data. Your information will only be used '
                'to provide and improve our services. We will never share your details with third parties '
                'without your consent.',
              ),
              const SizedBox(height: 16),
              _sectionTitle('Intellectual Property'),
              _sectionText(
                'All content, designs, logos, and other intellectual property in this app are owned '
                'by BricksNMix. Unauthorized copying, modification, or distribution is strictly prohibited.',
              ),
              const SizedBox(height: 16),
              _sectionTitle('Contact Us'),
              _sectionText(
                  'If you have questions about our legal policies, feel free to contact us:'),
              const SizedBox(height: 8),
              _contactRow(
                icon: Icons.email_outlined,
                label: 'pokaktech1@gmail.com',
                onTap: () => _launchMail('pokaktech1@gmail.com'),
              ),
              _contactRow(
                icon: Icons.language,
                label: 'https://www.bricksnmix.com',
                onTap: () => _launchUrl('https://www.bricksnmix.com'),
              ),
              const SizedBox(height: 24),
              Center(
                child: Text(
                  'Last updated: October 2025',
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _sectionText(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 6.0),
      child: Text(
        text,
        textAlign: TextAlign.justify,
        style:
            const TextStyle(fontSize: 15, color: Colors.black87, height: 1.4),
      ),
    );
  }

  Widget _contactRow({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6.0),
        child: Row(
          children: [
            Icon(icon, size: 20, color: Colors.green),
            const SizedBox(width: 10),
            Text(
              label,
              style: const TextStyle(
                color: Colors.blueAccent,
                decoration: TextDecoration.underline,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      Get.snackbar('Error', 'Could not open link');
    }
  }

  static Future<void> _launchMail(String email) async {
    final Uri uri = Uri(scheme: 'mailto', path: email);
    if (!await launchUrl(uri)) {
      Get.snackbar('Error', 'Could not open mail client');
    }
  }
}
