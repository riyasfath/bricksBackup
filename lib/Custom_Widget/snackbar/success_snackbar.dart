import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showCustomSnackbar(String message) {
  Get.rawSnackbar(
    backgroundColor: Appcolors.successSnackbarColor,
    margin: const EdgeInsets.only(
      bottom: 120,
      left: 10,
      right: 10,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 15),
    snackPosition: SnackPosition.BOTTOM,
    snackStyle: SnackStyle.FLOATING,
    duration: const Duration(seconds: 2),
    borderRadius: 20,
    messageText: Container(
      height: 50,
      alignment: Alignment.center,
      child: IntrinsicWidth(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              Assets.logo,
              height: 24,
              width: 24,
            ),
            const SizedBox(width: 10),
            Text(
              message,
              style: const TextStyle(
                color: Appcolors.pureWhite,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
