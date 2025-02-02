import 'package:bricksnmix/Screens/auth/user_auth/Signup_Successful.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

class CreateProfileDetailsController extends GetxController {
  final dio = Dio();
  RxBool isLoading = false.obs;
  RxBool loginResult = false.obs;

  void completeSignup(
    pcountry,
    pState,
    pCity,
    pAddress,
    pPincode,
  ) async {
    try {
      isLoading(true);
      String? errorMessage = await UserService.createprofiledetail(
        pcountry,
        pState,
        pCity,
        pAddress,
        pPincode,
      );

      if (errorMessage == null) {
        Get.offAll(() => const SignupSuccessfullPage());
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
