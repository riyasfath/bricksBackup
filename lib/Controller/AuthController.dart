import 'package:bricksnmix/Screens/auth/otp_login/Name_Screen.dart';
import 'package:bricksnmix/Screens/auth/otp_login/OTP_Screen.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  RxBool isEmailLoading = false.obs;
  RxBool isOtpLoading = false.obs;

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
        Get.to(() => OTPScreen(
              enteredEmailId: pEmailId,
            ));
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

  Future<void> sendOtpForLogin(pEmailId, pOtp, BuildContext context) async {
    try {
      print("entered email --> $pEmailId");
      print("otp -> $pOtp");
      isOtpLoading(true);
      String? errorMessage = await UserService.sendOtpForLogin(pEmailId, pOtp);

      if (errorMessage == null) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("OTP verified successfully"),
            ),
          );
        }
        Get.to(() => const NameScreen());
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
        'OTP validation Failed',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      isOtpLoading(false);
    }
  }
}
