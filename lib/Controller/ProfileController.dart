import 'package:bricksnmix/domain/userModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool editLoading = false.obs;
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
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }

  void editProfile(
    pPhoneNumber,
    pAddress,
    pPincode,
    pCity,
    pState,
    pCountry,
  ) async {
    final token = await getToken();

    if (token == null) {
      print('No token found');
      return;
    }

    try {
      editLoading(true);

      var result = await UserService.editUserProfile(
        pPhoneNumber,
        pAddress,
        pPincode,
        pCity,
        pState,
        pCountry,
      );
    } catch (e) {
      print(e);
    } finally {
      editLoading(false);
    }
  }
}
