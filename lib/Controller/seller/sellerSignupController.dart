import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/Screens/Seller/seller_login_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/seller_services.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:get/get.dart';

class SellerSignupController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool loginResult = false.obs;
  var errorMessage = ''.obs;
  RxBool isLoggedIn = false.obs;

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

  // =========== Seller Logout ==============//
  Future<void> sellerlogout() async {
    isLoading(true);
    errorMessage.value = '';

    final result = await SellerServices.sellerlogout();

    if (result == null) {
      isLoggedIn(false);
      Get.snackbar(
        'Success',
        'You have been logged out successfully',
        backgroundColor: Appcolors.forestGreen,
        colorText: Appcolors.pureWhite,
      );
      Get.offAll(() => const HomeScreen());
    } else {
      errorMessage.value = result;
      Get.snackbar(
        'Error',
        result,
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    }

    isLoading.value = false;
  }
}
