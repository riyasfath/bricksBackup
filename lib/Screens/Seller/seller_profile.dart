import 'package:bricksnmix/Controller/HomeController.dart';
import 'package:bricksnmix/Controller/seller/sellerSignupController.dart';
import 'package:bricksnmix/Custom_Widget/popups/seller_logout.dart';
import 'package:bricksnmix/Screens/Seller/seller_signup_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class SellerProfile extends StatefulWidget {
  const SellerProfile({super.key});

  @override
  State<SellerProfile> createState() => _SellerProfileState();
}

class _SellerProfileState extends State<SellerProfile> {
  bool isLoggedIn = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: Column(
        children: [
          const Center(
            child: Column(
              children: [
                SizedBox(height: 40),
                CircleAvatar(
                  radius: 80,
                  // backgroundImage: AssetImage(
                  //     'assets/avatar.png'),
                ),
                SizedBox(height: 20),
                Text(
                  'Jo',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(8.0),
              children: [
                ListTile(
                  leading: const Icon(Icons.person),
                  title: const Text(
                    'Profile',
                    style: TextStyle(fontSize: 18),
                  ),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.settings),
                  title: const Text(
                    'Settings',
                    style: TextStyle(fontSize: 18),
                  ),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.logout),
                  title: const Text(
                    'Logout',
                    style: TextStyle(fontSize: 18),
                  ),
                  onTap: () {
                    showSellerLogoutDialog(
                      context,
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
