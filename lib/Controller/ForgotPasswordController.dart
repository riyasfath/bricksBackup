import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
import 'package:bricksnmix/Screens/auth/forgot_password/otp.dart';
import 'package:bricksnmix/Screens/auth/forgot_password/verification.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isOtpLoading = false.obs;
  RxBool isNewPasswordLoading = false.obs;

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
        Get.to(() => VerificationScreen(enteredEmailId: pEmailId, otp: pOtp));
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

  Future<void> postChangePassword(
    pEmailId,
    pOtp,
    pNewPassword,
    BuildContext context,
  ) async {
    try {
      isNewPasswordLoading(true);
      String? errorMessage = await UserService.changePassword(
        pEmailId,
        pOtp,
        pNewPassword,
      );

      if (errorMessage == null) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Password Changed successfully"),
            ),
          );
        }
        Get.to(() => const Login());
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
      isNewPasswordLoading(false);
    }
  }
}
