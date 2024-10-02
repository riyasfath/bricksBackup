import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showSuccessSnackbar(String title, String message) {
  Get.snackbar(
    '',
    '',
    backgroundColor: Appcolors.successSnackbarColor,
    colorText: Appcolors.white,
    titleText: Text(
      title,
      style: const TextStyle(
        fontWeight: FontWeight.bold, // Set fontWeight to bold
        color: Appcolors.white,
        // fontSize: 25,
      ),
    ),
    messageText: Text(
      message,
      style: const TextStyle(
        fontWeight: FontWeight.normal, // Customize fontWeight for the message
        color: Appcolors.white,
        // fontSize: 25,
      ),
    ),
    snackPosition: SnackPosition.TOP,
    margin: const EdgeInsets.only(
        bottom: 120, left: 10, right: 10), // Increase margin from bottom
    padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 10), // Decrease total height by reducing padding
    snackStyle: SnackStyle.FLOATING, // Optional: make the snackbar floating
  );
}

// void showSuccessSnackbar(BuildContext context) {
//   const snackBar = SnackBar(
//     content: Text("Testing Snackbar"),
//     backgroundColor: Colors.teal,
//     dismissDirection: DismissDirection.up,
//     behavior: SnackBarBehavior.floating,
//     margin: EdgeInsets.only(
//       bottom: 120,
//       left: 10,
//       right: 10,
//     ),
//   );

//   ScaffoldMessenger.of(context).showSnackBar(snackBar);
// }
