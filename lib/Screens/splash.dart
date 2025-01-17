import 'dart:async';
import 'package:bricksnmix/Controller/LoginController.dart';
import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/Screens/UserInfoScreen/getStartedPage.dart';
import 'package:bricksnmix/Widgets/no_internet_screen.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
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
    final LoginController loginController = Get.find();

    if (connectionResult == ConnectivityResult.none) {
      Timer(
        const Duration(seconds: 3),
        () => Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ScreenNoInternet()),
        ),
      );
    } else {
      SessionServices.getSessionId(
        loginController,
      );

      Timer(
        const Duration(seconds: 3),
        () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
          );
          if (email == null || phone == null) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const GetStartedPage()),
            );
          } else {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const HomeScreen()),
            );
          }
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.logobackgroundgreen,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(Assets.assetsBricksnmixlogoRemovebgPreview),
          ],
        ),
      ),
    );
  }
}
