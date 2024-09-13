import 'package:bricksnmix/Controller/LoginController.dart';
import 'package:bricksnmix/Screens/Home.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showQuantityPopup(BuildContext context) {
  Get.lazyPut(() => LoginController());

  final LoginController loginController = Get.find<LoginController>();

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
              "Enter Quantity",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5.0),
            ),
            content: const Text(
              "Are you sure you want to logout?",
              style: TextStyle(fontSize: 16),
            ),
            actions: [
              Row(
                children: [
                  TextButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: const Text(
                        "Cancel",
                        style: TextStyle(
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.bold),
                      ),
                    ),

                    TextButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: const Text(
                        "Apply",
                        style: TextStyle(
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  
                ],
              )
              // TextButton(
              //   onPressed: () {
              //     Get.back();
              //   },
              //   child: const Text(
              //     "Cancel",
              //     style: TextStyle(
              //         fontSize: 15,
              //         color: Colors.black,
              //         fontWeight: FontWeight.bold),
              //   ),
              // ),
              // TextButton(
              //   onPressed: () async {
              //     Get.back();
              //     await loginController
              //         .logout();
              //     Get.offAll(
              //       () => const HomeScreen(),
              //     );
              //   },
              //   child: const Text(
              //     "Apply",
              //     style: TextStyle(
              //       fontSize: 15,
              //       color: Colors.red,
              //       fontWeight: FontWeight.bold,
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      );
    },
  );
}
