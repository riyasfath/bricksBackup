import 'dart:async';

import 'package:bricksnmix/Screens/Account_Screen.dart';
import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/Screens/getStartedPage.dart';
import 'package:bricksnmix/Screens/login.dart';
import 'package:flutter/material.dart';
import '../generated/appColors.dart';
import '../generated/assets.dart';

void main() {
  runApp(const MaterialApp(
    home: Splash(),
  ));
}


class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    Timer(
      const Duration(seconds: 3),
      () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const HomeScreen(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.backgroundsplash,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(Assets.assetsBricksnmixlogoRemovebgPreview),
        ],
      ),
    );
  }
}
