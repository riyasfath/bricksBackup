import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Screens/auth/user_auth/Signup_Successful.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

class UsersignupController extends GetxController {
  final dio = Dio();
  RxBool isLoading = false.obs;
  final AccessController accessController = Get.find<AccessController>();

  void completeSignup(
    firstName,
    lastName,
    emailId,
    mobileNumber,
    organizationName,
    licenseNumber,
    bankName,
    accountNumber,
    ifscCode,
    taxNumber,
    organizationAddress,
    location,
    country,
    state,
    city,
    address,
    pincode,
    password,
    confirmPassword,
    isOrgAvailable,
  ) async {
    try {
      isLoading(true);
      String? errorMessage = await UserService.createUserAccount(
        firstName,
        lastName,
        emailId,
        mobileNumber,
        organizationName,
        licenseNumber,
        bankName,
        accountNumber,
        ifscCode,
        taxNumber,
        organizationAddress,
        location,
        country,
        state,
        city,
        address,
        pincode,
        password,
        confirmPassword,
        accessController,
        isOrgAvailable,
      );

      if (errorMessage == null) {
        print("------------- sign up successfull =====>");
        Get.offAll(() => const SignupSuccessfullPage());
        accessController.isLogin();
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
        'Signup Failed',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      isLoading(false);
    }
  }
}
