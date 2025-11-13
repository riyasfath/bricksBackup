import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/Screens/auth/user_info_screens/userInfoScreen.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:get/get.dart';

class Getstartedpagecontroller extends GetxController {
  RxBool buttonLoading = false.obs;
  RxBool exploreButtonLoading = false.obs;

  void onButtonPressed() async {
    buttonLoading(true);

    await Future.delayed(const Duration(seconds: 3), () {
      buttonLoading(false);
    });

    Get.offAll(() => const UserInfoScreen());
  }

  void tempUserRegister(pEmail, pPhoneNumber) async {
    try {
      exploreButtonLoading(true);

      var res = await UserService.temporaryUserRegister(pEmail, pPhoneNumber);

      if (res == null) {
        Get.offAll(() => const HomeScreen());
      } else {
        Get.snackbar(
          'Error',
          'Registration failed',
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Registration failed',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      exploreButtonLoading(false);
    }
  }
}
