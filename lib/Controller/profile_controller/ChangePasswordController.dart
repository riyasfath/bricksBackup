import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/Screens/profile/change_password/new_password.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/changepassword_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bricksnmix/Screens/profile/change_password/otp_verification_page.dart';

class ChangepasswordController extends GetxController {
  var requestOtpLoading = false.obs;
  var verifyOtpLoading = false.obs;
  var changeLoading = false.obs;

  Future<void> requestOtp(registeredEmailId) async {
    requestOtpLoading(true);
    try {
      String? response = await ChangepasswordService.requestOtp();
      if (response == null) {
        Get.snackbar(
          'Success',
          'OTP has been sent to $registeredEmailId',
          backgroundColor: Appcolors.forestGreen,
          colorText: Appcolors.white,
        );
        Get.to(() => OtpverificationPage(registeredEmailId: registeredEmailId));
      } else {
        Get.snackbar(
          'Error',
          response,
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'An unexpected error occurred',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      requestOtpLoading(false);
    }
  }

  Future<void> verifyOtp(
    String otp,
    BuildContext context,
  ) async {
    try {
      verifyOtpLoading(true);
      String? response = await ChangepasswordService.verifyOtp(otp);

      if (response == null) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("OTP verified successfully"),
            ),
          );
        }
        Get.to(() => NewPasswordPage(enteredOtp: otp));
      } else {
        Get.snackbar(
          'Error',
          response,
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
      verifyOtpLoading(false);
    }
  }

  Future<void> changePassword(
    newPassword,
    confirmPassword,
    otp,
    BuildContext context,
  ) async {
    try {
      changeLoading(true);
      String? errorMessage = await ChangepasswordService.updatePassword(
        newPassword,
        confirmPassword,
        otp,
      );

      if (errorMessage == null) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Password Changed successfully"),
            ),
          );
        }
        Get.to(() => const HomeScreen());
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
      changeLoading(false);
    }
  }
}
