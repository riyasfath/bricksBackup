import 'dart:async';
import 'package:bricksnmix/Screens/UserInfoScreen/UserInfoScreen.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/Widgets/no_internet_screen.dart';
import 'package:flutter/material.dart';
import '../generated/appColors.dart';
import '../generated/assets.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    checkDataConnction();
    // Timer(
    //   const Duration(seconds: 3),
    //   () => Navigator.pushReplacement(
    //     context,
    //     MaterialPageRoute(
    //       builder: (context) => const HomeScreen(),
    //     ),
    //   ),
    // );
  }

  void checkDataConnction() async {
    final connectionResult = await Connectivity().checkConnectivity();

    if (connectionResult == ConnectivityResult.none) {
      Timer(
        const Duration(seconds: 3),
        () => Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ScreenNoInternet()),
        ),
      );
    } else {
      // Data connection available, proceed
      Timer(
        const Duration(seconds: 3),
        () => Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
          // MaterialPageRoute(builder: (context) => const UserInfoScreen()),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.backgroundsplash,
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
