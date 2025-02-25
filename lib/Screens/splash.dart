import 'dart:async';
import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/Screens/auth/otp_login/Email_Screen.dart';
import 'package:bricksnmix/Screens/auth/user_info_screens/getStartedPage.dart';
import 'package:bricksnmix/Screens/auth/user_login/sign_in.dart';
import 'package:bricksnmix/Widgets/no_internet_screen.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/services/session_services.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    checkDataConnection();
  }

  void checkDataConnection() async {
    final connectionResult = await Connectivity().checkConnectivity();
    var box = await Hive.openBox('userBox');
    String? email = box.get('email');
    String? phone = box.get('phone');
    String? getStartedStatus = box.get('getStartedStatus');
    bool loginStatus = await getLoginStatus();

    final LoginController loginController = Get.find();

    if (connectionResult == ConnectivityResult.none) {
      Timer(
        const Duration(seconds: 3),
        () => Get.to(() => const ScreenNoInternet()),
      );
    } else {
      SessionServices.getSessionId(
        loginController,
      );

      Timer(
        const Duration(seconds: 3),
        () {
          Get.offAll(() => const HomeScreen());
          if (getStartedStatus == null) {
            Get.offAll(() => const GetStartedPage());
          } else {
            loginStatus
                ? Get.offAll(() => const HomeScreen())
                : Get.offAll(() => const SemiLogin());
            // Get.to(() => const HomeScreen());
          }
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.darkSpringGreen,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(Assets.assetsBricksnmixsplashlogo),
          ],
        ),
      ),
    );
  }
}
