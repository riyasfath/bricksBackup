import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showFailureSnackbar(String title, String message) {
  Get.snackbar(
    '',
    '',
    backgroundColor: Appcolors.red,
    colorText: Appcolors.white,
    titleText: Text(
      title,
      style: const TextStyle(
        fontWeight: FontWeight.bold, // Set fontWeight to bold
        color: Appcolors.white,
        fontSize: 25,
      ),
    ),
    messageText: Text(
      message,
      style: const TextStyle(
        fontWeight: FontWeight.normal, // Customize fontWeight for the message
        color: Appcolors.white,
        fontSize: 25,
      ),
    ),
    snackPosition: SnackPosition.TOP,
    margin: const EdgeInsets.only(
        bottom: 120, left: 10, right: 10), // Increase margin from bottom
    padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 10), // Decrease total height by reducing padding
    snackStyle: SnackStyle.FLOATING, // Optional: make the snackbar floating
    // duration: const Duration(seconds: 2),
  );
}