import 'package:bricksnmix/services/auth_storage.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class AccessController extends GetxController {
  RxBool checkingIsLoggedIn = false.obs;
  RxBool isCustomer = false.obs;
  RxBool profileCompletionStatus = true.obs;

  @override
  void onInit() {
    getProfileCompletionStatus();
    super.onInit();
  }

  Future<void> getProfileCompletionStatus() async {
    bool status = await getProfileCompletedStatus();
    profileCompletionStatus.value = status;
  }

  Future<void> checkLoginStatus() async {
    String? token = await storage.read(key: 'jwt_token');
    checkingIsLoggedIn.value = token != null;
  }

  Future<void> isLogout() async {
    await storage.delete(key: 'jwt_token');
    checkingIsLoggedIn.value = false;
    profileCompletionStatus.value = true;
  }

  Future<void> isLogin() async {
    checkingIsLoggedIn.value = true;
  }

  Future<void> checkUserType() async {
    String? userType = (await storage.read(key: 'user_type'))?.trim();
    isCustomer.value = userType == "customer";
  }
}
