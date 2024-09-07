import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/Screens/Seller/seller_home_page.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final dio = Dio();

  RxBool obscure = false.obs;
  RxBool loginResult = false.obs;
  var errorMessage = ''.obs;
  String username = '';
  RxBool loading = false.obs;

  void postLogin(pUsername, pPassword, context) async {
    try {
      
      loading(true);
      var res = await UserService.userSignIn(pUsername, pPassword, context);


      if (res != null && res.username.isNotEmpty) {
        username = res.username;
      } else {
        username = 'hellowwwww';
      }

      print(username);

      if (res != null) {
        if (res.userType == 'seller') {
          Get.offAll(() => const SellersHomepage());
        } else {
          Get.offAll(() => const HomeScreen());
        }
      } else {
      print("--------------------vannu--------------");
        loginResult(false);
        Get.snackbar(
          'Error',
          'Login failed',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      loginResult(false);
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
}
