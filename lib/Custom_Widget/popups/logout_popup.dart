import 'package:bricksnmix/Controller/ProfileController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showLogoutDialog(BuildContext context,
    {required VoidCallback onConfirmLogout}) {
  Get.lazyPut(() => LoginController());
  Get.lazyPut(() => ProfileController());

  final LoginController loginController = Get.find<LoginController>();
  final ProfileController profileController = Get.find<ProfileController>();

  showGeneralDialog(
    context: context,
    pageBuilder: (context, animation1, animation2) {
      return Container();
    },
    transitionDuration: const Duration(milliseconds: 300),
    transitionBuilder: (context, a1, a2, widget) {
      return ScaleTransition(
        scale: Tween<double>(begin: 0.5, end: 1.0).animate(a1),
        child: FadeTransition(
          opacity: Tween<double>(begin: 0.5, end: 1.0).animate(a1),
          child: AlertDialog(
            title: const Text(
              "Confirm Logout",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(13.0),
            ),
            content: const Text(
              "Are you sure you want to logout?",
              style: TextStyle(fontSize: 16),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Get.back();
                },
                child: const Text(
                  "Cancel",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              TextButton(
                onPressed: () async {
                  Get.back();
                  await storeLoginStatus(false);
                  await loginController.userLogout();
                  onConfirmLogout();
                  Get.offAll(
                    () => const HomeScreen(),
                  ); // Navigate to the HomeScreen
                },
                child: const Text(
                  "Logout",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
