import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/domain/simpleProfileModel.dart';
import 'package:bricksnmix/domain/userModel.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:package_info_plus/package_info_plus.dart';

class ProfileController extends GetxController {
  final LoginController loginController = Get.find();
  final AccessController accessController = Get.find<AccessController>();
  RxString appVersion = ''.obs;
  RxBool isLoading = false.obs;
  RxBool editLoading = false.obs;
  var userList = <UserModel>[].obs;
  RxBool isLoggedIn = false.obs;
  RxBool isSimpleProfileLoading = false.obs;
  var simpleUserList = <SimpleProfileModel>[].obs;
  RxString hiveEmailId = ''.obs;
  RxString hiveMobileNumber = ''.obs;

  @override
  void onInit() {
    getUserProfile();
    // getSimpleUserProfile();
    getTemporaryUserFromHive();
    getAppVersion();
    super.onInit();
  }

  Future<void> getTemporaryUserFromHive() async {
    var box = await Hive.openBox('userBox');
    hiveEmailId(box.get('email'));
    hiveMobileNumber(box.get('phone'));
  }

  Future<void> getAppVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    appVersion.value = packageInfo.version;
  }

  void getUserProfile() async {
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
// old edit profile
  // void editProfile(
  //   pPhoneNumber,
  //   pAddress,
  //   pPincode,
  //   pCity,
  //   pState,
  //   pCountry,
  // ) async {
  //   final token = await getToken();

  //   if (token == null) {
  //     print('No token found');
  //     return;
  //   }

  //   try {
  //     editLoading(true);

  //     var result = await UserService.editUserProfile(
  //       pPhoneNumber,
  //       pAddress,
  //       pPincode,
  //       pCity,
  //       pState,
  //       pCountry,
  //     );

  //     if (result == null) {
  //       onInit();
  //     } else {
  //       Get.snackbar(
  //         'Error',
  //         'failed to update',
  //         backgroundColor: Appcolors.red,
  //         colorText: Appcolors.white,
  //       );
  //     }
  //   } catch (e) {
  //     Get.snackbar(
  //       'Error',
  //       'failed to update',
  //       backgroundColor: Appcolors.red,
  //       colorText: Appcolors.white,
  //     );
  //   } finally {
  //     editLoading(false);
  //   }
  // }
  void editProfile(
    pFirstname,
    pLastname,
    pMobileNumber,
    pAddress,
    pState,
    pCountry,
    pCity,
    pPincode,
  ) async {
    final token = await getToken();

    if (token == null) {
      print('No token found');
      return;
    }

    try {
      editLoading(true);

      var result = await UserService.editUserProfile(
        pFirstname,
        pLastname,
        pMobileNumber,
        pAddress,
        pState,
        pCountry,
        pCity,
        pPincode,
      );

      if (result == null) {
        onInit();
      } else {
        Get.snackbar(
          'Error',
          'failed to update',
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'failed to update',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      editLoading(false);
    }
  }

  void getSimpleUserProfile() async {
    try {
      isSimpleProfileLoading(true);

      List<SimpleProfileModel> simpleUser =
          await UserService.getUserSimpleProfile(accessController);

      if (simpleUser.isNotEmpty) {
        simpleUserList.value = simpleUser;
      }
    } catch (e) {
      print(e);
    } finally {
      update();
      isSimpleProfileLoading(false);
    }
  }
}
