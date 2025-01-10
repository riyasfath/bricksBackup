import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/Screens/Seller/seller_home_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:bricksnmix/utils/web_socket.dart';
import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final dio = Dio();

  RxBool obscure = false.obs;
  RxBool loginResult = false.obs;
  var errorMessage = ''.obs;
  String username = '';
  RxBool loading = false.obs;
  RxBool isLoggedIn = false.obs;
  RxBool checkingIsLoggedIn = false.obs;
  RxBool isLoading = false.obs;
  RxInt cartCount = 0.obs;
  RxBool isCartProductAvailable = false.obs;

  @override
  void onInit() {
    checkLoginStatus();

    super.onInit();
  }

  Future<void> checkLoginStatus() async {
    String? token = await storage.read(key: 'jwt_token');
    checkingIsLoggedIn.value = token != null;
  }

  Future<void> isLogout() async {
    await storage.delete(key: 'jwt_token');
    checkingIsLoggedIn.value = false;
  }

  Future<void> isLogin() async {
    checkingIsLoggedIn.value = true;
  }

  void postLogin(pUsername, pPassword, context) async {
    final CartController cartController = Get.find<CartController>();
    try {
      loading(true);

      var res = await UserService.userSignIn(pUsername, pPassword, context);

      if (res != null && res.username.isNotEmpty) {
        sendDeviceToken();
        WebSocketService.webSocket();
        username = res.username;
        res.cartCount != null ? cartCount.value = res.cartCount : 0;
        cartController.updateCartCount(cartCount.value);
        cartCount.value == 0
            ? isCartProductAvailable(false)
            : isCartProductAvailable(true);
      } else {
        username = 'hellowwwww';
      }
      print(cartCount);

      if (res != null) {
        isLogin();
        isLoggedIn(true);
        if (res.userType == 'seller') {
          Get.offAll(() => const SellersHomepage());
        } else {
          Get.offAll(() => const HomeScreen());
        }
      } else {
        isLoggedIn(false);
        Get.snackbar(
          'Error',
          'Login failed',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      isLoggedIn(false);
      Get.snackbar(
        'Error',
        'Login failed',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      loading(false);
    }
  }

  Future<void> userLogout() async {
    final CartController cartController = Get.find<CartController>();

    isLoading(true);
    errorMessage.value = '';

    final result = await UserService.logout();

    if (result == null) {
      isLoggedIn(false);
      cartController.clearCart();
      cartCount.value = 0;
      cartController.makeCartCountZero();
      Get.snackbar(
        'Success',
        'You have been logged out successfully',
        backgroundColor: Appcolors.forestGreen,
        colorText: Appcolors.pureWhite,
      );
      // Navigate to login screen or other appropriate action
      Get.offAll(() => const HomeScreen());
    } else {
      errorMessage.value = result;
      Get.snackbar(
        'Error',
        result,
        // snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    }

    isLoading.value = false;
  }

  Future<void> sendDeviceToken() async {
    try {
      final FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
      String? token = await firebaseMessaging.getToken();
      await UserService.addDeviceToken(token);
    } catch (e) {
      print(e);
    }
  }
}
