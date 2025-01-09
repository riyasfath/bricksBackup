import 'package:bricksnmix/Screens/forgot_password/otp.dart';
import 'package:bricksnmix/Screens/forgot_password/verification.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isOtpLoading = false.obs;

  Future<void> postRequestOtp(pEmailId, BuildContext context) async {
    try {
      isLoading(true);
      String? errorMessage = await UserService.requestOtp(pEmailId);

      if (errorMessage == null) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Otp has sent to your email id"),
            ),
          );
        }
        Get.to(() => OtpScreen(enteredEmailId: pEmailId));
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
      isLoading(false);
    }
  }

  Future<void> postVerifyOtp(pEmailId, pOtp, BuildContext context) async {
    try {
      isOtpLoading(true);
      String? errorMessage = await UserService.verifyOtp(pEmailId, pOtp);

      if (errorMessage == null) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("OTP verified successfully"),
            ),
          );
        }
        Get.to(() => const VerificationScreen());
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
