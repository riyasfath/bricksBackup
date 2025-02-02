import 'package:bricksnmix/Screens/auth/user_auth/Organization_Details.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

class CreateProfileController extends GetxController {
  final dio = Dio();
  RxBool isLoading = false.obs;
  RxBool loginResult = false.obs;

  void postSignup(pUsername, pFirstname, pLastname, pEmail, pPassword,
      pConfirmPassword) async {
    try {
      isLoading(true);
      String? errorMessage = await UserService.completeSignup(
        pUsername,
        pFirstname,
        pLastname,
        pEmail,
        pPassword,
        pConfirmPassword,
      );

      if (errorMessage == null) {
        // Get.offAll(() => const Login());
        Get.offAll(() => const OrganizationDetails());
      } else {
        loginResult(false);
        Get.snackbar(
          'Error',
          errorMessage,
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } catch (e) {
      loginResult(false);
      Get.snackbar(
        'Error',
        'Signup Failed',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      isLoading(false);
    }
  }
}
