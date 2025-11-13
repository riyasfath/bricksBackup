import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EmptyWishlist extends StatelessWidget {
  const EmptyWishlist({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(Assets.emptyListImg),
            const SizedBox(
              height: 20,
            ),
            const Text(
              "Your wishlist is empty!",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Appcolors.grey,
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            const Text(
              "Well, Not Anymore",
              style: TextStyle(
                fontSize: 15,
                color: Appcolors.grey,
              ),
            ),
            const SizedBox(
              height: 25,
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Appcolors.forestGreen,
              ),
              onPressed: () {
                Get.offAll(() => HomeScreen());
              },
              child: const Text(
                'Explore Bricksnmix',
                style: TextStyle(
                  color: Appcolors.pureWhite,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
