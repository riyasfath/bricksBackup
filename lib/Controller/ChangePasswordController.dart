import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/changepassword_service.dart';

import 'package:get/get.dart';
import 'package:bricksnmix/Screens/profile/change_password/otp_verification_page.dart';

class ChangepasswordController extends GetxController {
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  /// Request OTP and navigate to OTP verification page
  Future<void> requestOtp() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      String? response = await ChangepasswordService.requestOtp();

      if (response == null) {
        // OTP sent successfully, show success message
        Get.snackbar(
          'Success',
          'OTP has been sent.',
          backgroundColor: Appcolors.forestGreen,
          colorText: Appcolors.white,
        );
        Get.to(() => const OtpverificationPage());
      } else {
        // Show error message
        errorMessage.value = response;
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
      isLoading.value = false;
    }
  }
}
