import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/domain/organisationModel.dart';
import 'package:bricksnmix/domain/simpleProfileModel.dart';
import 'package:bricksnmix/domain/userModel.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/services/organisation_services.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:package_info_plus/package_info_plus.dart';

class ProfileController extends GetxController {
  final LoginController loginController = Get.find();
  final AccessController accessController = Get.find<AccessController>();
  RxString appVersion = ''.obs;
  RxBool isLoading = false.obs;
  RxBool editLoading = false.obs;
  RxBool isOrganizationLoading = false.obs;
  RxBool editOrganizationLoading = false.obs;
  RxBool isAgentLoading = false.obs;
  var userList = <UserModel>[].obs;
  RxBool isLoggedIn = false.obs;
  RxBool isSimpleProfileLoading = false.obs;
  var simpleUserList = <SimpleProfileModel>[].obs;
  RxString hiveEmailId = ''.obs;
  RxString hiveMobileNumber = ''.obs;
  var errorMessage = ''.obs;
  var organizationList = <OrganizationModel>[].obs;
  RxBool isOrganizationAvailable = false.obs;

  @override
  void onInit() {
    getSimpleUserProfile();
    getAppVersion();
    getUserProfile();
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

  Future<void> getUserProfile() async {
    try {
      isLoading(true);
      List<UserModel> user = await UserService.getUserProfile();

      if (user.isNotEmpty) {
        userList.value = user;
        bool isProfileCompleted = userList[0].isProfileCompleted;
        await storeProfileCompletedStatus(isProfileCompleted);
        await accessController.getProfileCompletionStatus();
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }

  Future<void> editProfile(
    pFirstname,
    pLastname,
    pMobileNumber,
    pAddress,
    pCountry,
    pState,
    pCity,
    pPincode,
  ) async {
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
        getUserProfile();
        Get.snackbar(
          'Success',
          'Profile updated successfully',
          backgroundColor: Appcolors.forestGreen,
          colorText: Appcolors.pureWhite,
        );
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

  Future<void> fetchOrganization() async {
    try {
      isOrganizationLoading(true);
      List<OrganizationModel> organisation =
          await OrganizationService.getOrganization();

      if (organisation.isNotEmpty) {
        organizationList.value = organisation;
        isOrganizationAvailable(true);
      } else {
        organizationList.clear();
        isOrganizationAvailable(false);
      }
    } catch (e) {
      print(e);
    } finally {
      isOrganizationLoading(false);
    }
  }

  Future<void> editOrganization(
    String name,
    String licenseNumber,
    String bankName,
    String accountNumber,
    String ifsc,
    String taxNumber,
    String address,
    String location,
    bool isOrganizationAvailable,
  ) async {
    try {
      editOrganizationLoading(true);

      var result = await OrganizationService.editOrganization(
        name,
        licenseNumber,
        bankName,
        accountNumber,
        ifsc,
        taxNumber,
        address,
        location,
        isOrganizationAvailable,
      );

      if (result == null) {
        onInit();
        Get.snackbar(
          'Success',
          'Organization updated successfully',
          backgroundColor: Appcolors.forestGreen,
          colorText: Appcolors.pureWhite,
        );
      } else {
        Get.snackbar(
          'Error',
          'failed to update Organization',
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'failed to update Organization',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      editOrganizationLoading(false);
    }
  }

  Future<void> addAgentCode(agentCode, BuildContext context) async {
    try {
      isAgentLoading(true);
      String? errorMessage = await UserService.addAgentCode(agentCode);

      if (errorMessage == null) {
        if (context.mounted) {
          Fluttertoast.showToast(
            msg: "Agent Code Successfully Added",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            backgroundColor: Appcolors.forestGreen,
            textColor: Appcolors.pureWhite,
          );
        }
        Get.to(() => const HomeScreen());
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
        'email validation failed',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      isAgentLoading(false);
    }
  }
}
