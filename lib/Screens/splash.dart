import 'dart:async';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/Screens/auth/splash_screen.dart';
import 'package:bricksnmix/Screens/auth/user_info_screens/getStartedPage.dart';
import 'package:bricksnmix/Screens/auth/user_login/Animated_Login.dart';
import 'package:bricksnmix/Screens/auth/user_login/sign_in.dart';
import 'package:bricksnmix/Widgets/no_internet_screen.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool hasSeenOnboarding = prefs.getBool('hasSeenOnboarding') ?? false;

    if (connectionResult == ConnectivityResult.none) {
      Timer(
        const Duration(seconds: 3),
        () => Get.to(() => const ScreenNoInternet()),
      );
    } else {
      // SessionServices.getSessionId(
      //   loginController,
      // );

      Timer(
        const Duration(seconds: 3),
        () {
          // Get.offAll(() => const HomeScreen());
          // if (getStartedStatus == null) {
          //   Get.offAll(() => const GetStartedPage());
          // } else {
          //   loginStatus
          //       ? Get.offAll(() => const HomeScreen())
          //       : Get.offAll(() => const SemiLogin());
          // }

          if (hasSeenOnboarding) {
            loginStatus
                ? Get.offAll(() => const HomeScreen())
                : Get.offAll(() => const SemiLogin());
          } else {
            Get.offAll(() => const SplashScreen());
          }
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.darkSpringGreen,
      body: Container(
        margin: const EdgeInsets.only(
          top: 40,
          left: 15,
          right: 15,
          bottom: 30,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Appcolors.pureWhite,
            width: 2.0,
          ),
        ),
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
