import 'package:bricksnmix/Screens/Seller/seller_login_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:get/get.dart';

class SellerSignupController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool loginResult = false.obs;

  void postSignup(pUsername, pEmail, pPassword, pConfirmPassword) async {
    try {
      isLoading(true);
      String? errorMessage = await UserService.sellerSignup(
        pUsername,
        pEmail,
        pPassword,
        pConfirmPassword,
      );

      if (errorMessage == null) {
        Get.offAll(() => const SellerLoginPage());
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
