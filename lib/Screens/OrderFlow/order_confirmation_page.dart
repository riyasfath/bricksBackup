import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderConfirmationPage extends StatelessWidget {
  const OrderConfirmationPage({super.key});

  @override
  Widget build(BuildContext context) {
    var screeenSize = MediaQuery.of(context).size;
    var width = screeenSize.width;
    var height = screeenSize.height;
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text(
      //     'Order confirmation page',
      //     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      //   ),
      //   centerTitle: true,
      //   leading: IconButton(
      //     icon: const Icon(Icons.arrow_back),
      //     onPressed: () {
      //       Get.back();
      //     },
      //   ),
      // ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Container(
                width: width * 0.2,
                height: height * 0.2,
                decoration: const BoxDecoration(
                  color: Appcolors.forestGreen,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Image.asset(
                    Assets.tickImg,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const Text(
              "Order Confirmed !",
              style: TextStyle(
                color: Appcolors.black,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            SizedBox(
              height: height * 0.01,
            ),
            const Text(
              "Your order has been placed successfully.",
              style: TextStyle(
                color: Appcolors.grey,
                fontSize: 16,
              ),
            ),
            SizedBox(
              height: height * 0.01,
            ),
            const Text(
              "Get delivery with 1 week",
              style: TextStyle(
                color: Appcolors.grey,
                fontSize: 16,
              ),
            ),
            SizedBox(
              height: height * 0.01,
            ),
            InkWell(
              onTap: () {
                print("button pressed");
              },
              child: const Text(
                "Track My Order",
                style: TextStyle(
                  color: Appcolors.forestGreen,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(
              height: height * 0.05,
            ),
            SizedBox(
              width: width * width,
              child: ElevatedButton(
                onPressed: () {
                  Get.to(() => const HomeScreen());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Appcolors.forestGreen,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Continue Shopping',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Appcolors.pureWhite,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
