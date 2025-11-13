import 'package:flutter/material.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:get/get.dart';

class OfflinePoliciesPage extends StatelessWidget {
  const OfflinePoliciesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Appcolors.pureWhite,
      appBar: AppBar(
        backgroundColor: Appcolors.forestGreen,
        title: Text(
          'Offline Policies'.tr,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,
          vertical: height * 0.02,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Our Commitment to Offline Policies'.tr,
              style: TextStyle(
                fontSize: width * 0.05,
                fontWeight: FontWeight.bold,
                color: Appcolors.forestGreen,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'At Bricksnmix, we ensure our customers and partners have full access to important policies even without an internet connection. These policies describe how we handle transactions, returns, data, and privacy in offline mode.'
                  .tr,
              style: TextStyle(
                fontSize: width * 0.038,
                color: Colors.black87,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),
            _buildSectionTitle('1. Offline Purchase Policy'.tr),
            _buildSectionBody(
              'If your device goes offline, you can still place orders through authorized offline partners or service centers. All transactions will be synced once you reconnect to the internet.'
                  .tr,
            ),
            const SizedBox(height: 20),
            _buildSectionTitle('2. Return & Refund Policy'.tr),
            _buildSectionBody(
              'Offline purchases follow the same return and refund policies as online transactions. Please keep your receipt and order reference number for smooth processing.'
                  .tr,
            ),
            const SizedBox(height: 20),
            _buildSectionTitle('3. Data Collection & Privacy'.tr),
            _buildSectionBody(
              'While offline, Bricksnmix only stores necessary order details temporarily on your device. No personal data is shared or uploaded until an active internet connection is established.'
                  .tr,
            ),
            const SizedBox(height: 20),
            _buildSectionTitle('4. Dispute Resolution'.tr),
            _buildSectionBody(
              'For any dispute arising from offline transactions, please contact our customer support team. All cases will be reviewed following Bricksnmix’s standard dispute resolution policy.'
                  .tr,
            ),
            const SizedBox(height: 20),
            _buildSectionTitle('5. Contact Support'.tr),
            _buildSectionBody(
              'You can reach us anytime via our support hotline or visit your nearest Bricksnmix partner store for assistance.'
                  .tr,
            ),
            const SizedBox(height: 30),
            Center(
              child: Text(
                'Last Updated: 10 October 2025'.tr,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: width * 0.035,
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildSectionBody(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        color: Colors.black87,
        height: 1.5,
      ),
    );
  }
}
