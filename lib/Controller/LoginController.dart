import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final dio = Dio();

  RxBool obscure = false.obs;
  RxBool loginResult = false.obs;
  var errorMessage = ''.obs;
  RxBool loading = false.obs;

  void postLogin(pUsername, pPassword, context) async {
    try {
      loading(true);
      var token = await UserService.userSignIn(pUsername, pPassword, context);

      if (token != null) {
        Get.offAll(() => const HomeScreen());
      } else {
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
