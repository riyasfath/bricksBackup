import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/Screens/auth/otp_login/Name_Screen.dart';
import 'package:bricksnmix/Screens/auth/user_login/OTP_verify.dart';

import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  RxBool isEmailLoading = false.obs;
  RxBool isOtpLoading = false.obs;
  RxBool isNameLoading = false.obs;

  Future<void> postEmailLogin(pEmailId, BuildContext context) async {
    try {
      isEmailLoading(true);
      String? errorMessage = await UserService.requestEmailLogin(pEmailId);

      if (errorMessage == null) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Otp has sent to your email id"),
            ),
          );
        }
        Get.to(() => UpiNumberInputScreen(
              enteredEmailId: pEmailId,
            ));
        // Get.to(() => SemiOTP(
        //       enteredEmailId: pEmailId,
        //     ));
        // Get.to(() => AnimatedSemiOTP(
        //       enteredEmailId: pEmailId,
        //     ));
      } else {
        Get.snackbar(
          'Error',
          errorMessage,
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'email validation failed',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      isEmailLoading(false);
    }
  }

  Future<void> sendOtpForLogin(
    String pEmailId,
    String pOtp,
    BuildContext context,
  ) async {
    final AccessController accessController = Get.find<AccessController>();
    final CartController cartController = Get.find<CartController>();
    try {
      isOtpLoading(true);
      String? response = await UserService.sendOtpForLogin(
        pEmailId,
        pOtp,
        accessController,
        cartController,
      );

      if (response == null) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("OTP verified successfully"),
            ),
          );
        }
        Get.to(() => NameScreen(enteredEmailId: pEmailId));
      } else if (!response.startsWith("Error:")) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("OTP verified successfully"),
            ),
          );
        }
        Get.offAll(() => const HomeScreen());
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(response),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'OTP validation Failed',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      isOtpLoading(false);
    }
  }

  Future<void> addNameForLogin(
    emailId,
    firstName,
    BuildContext context,
  ) async {
    final AccessController accessController = Get.find<AccessController>();
    try {
      isNameLoading(true);
      String? errorMessage = await UserService.addNameForLogin(
        emailId,
        firstName,
        accessController,
      );

      if (errorMessage == null) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Name Added Successfully"),
            ),
          );
        }
        Get.offAll(() => const HomeScreen());
      } else {
        Get.snackbar(
          'Error',
          errorMessage,
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Name added failed',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      isNameLoading(false);
    }
  }
}
