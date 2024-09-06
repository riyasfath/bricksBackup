import 'package:bricksnmix/domain/userModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  RxBool isLoading = false.obs;
  var userList = <UserModel>[].obs;

  @override
  void onInit() {
    getUserProfile();
    super.onInit();
  }

  void getUserProfile() async {
    final token = await getToken();

    if (token == null) {
      print('No token found');
      return;
    }
    try {
      isLoading(true);

      List<UserModel> user = await UserService.getUserProfile();

      if (user.isNotEmpty) {
        userList.value = user;
        print("${userList[0].slug}, details");
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }
}
