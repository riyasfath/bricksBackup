import 'package:bricksnmix/Screens/fragments/Dashboard.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupSuccessfullPage extends StatefulWidget {
  const SignupSuccessfullPage({super.key});

  @override
  State<SignupSuccessfullPage> createState() => _SignupSuccessfullPageState();
}

class _SignupSuccessfullPageState extends State<SignupSuccessfullPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Appcolors.darkSpringGreen,
        body: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset("assets/check_circle.png"),
                const Text(
                  "Great!",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Appcolors.pureWhite,
                  ),
                ),
                const SizedBox(
                  height: 4,
                ),
                const Text(
                  "Your registration is Successful.",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Appcolors.pureWhite,
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Appcolors.yellowOrange,
                      foregroundColor: Appcolors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      Get.offAll(() => const Dashboard());
                    },
                    child: const Text(
                      'Explore Bricksnmix',
                      style: TextStyle(
                        fontSize: 15,
                        color: Appcolors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
                SizedBox(
                  height: 50,
                  child: Center(
                    child: Image.asset(Assets.bricksNewLogo),
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
