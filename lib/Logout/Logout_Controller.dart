import 'package:bricksnmix/services/user_services.dart';
import 'package:get/get.dart';

class LogoutController extends GetxController {
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  // Method to handle logout
  Future<void> logout() async {
    isLoading.value = true;
    errorMessage.value = '';

    final result = await UserService.logout();

    if (result == null) {
      Get.snackbar('Success', 'You have been logged out successfully');
      // Navigate to login screen or other appropriate action
      Get.offAllNamed('/login');
    } else {
      errorMessage.value = result;
      Get.snackbar('Error', result, snackPosition: SnackPosition.BOTTOM);
    }

    isLoading.value = false;
  }
}
