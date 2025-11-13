import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ShowNotPurchaseProductBottomSheet extends StatelessWidget {
  const ShowNotPurchaseProductBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    var screeenSize = MediaQuery.of(context).size;
    var width = screeenSize.width;
    var height = screeenSize.height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Appcolors.pureWhite,
        title: const Text(
          "Review Product",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "Review Access for Buyers Only",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
            SizedBox(
              height: height * 0.02,
            ),
            const Text(
              "You can only review this product after purchasing it. Complete your purchase to share your feedback!",
              style: TextStyle(
                fontSize: 13,
              ),
            ),
            SizedBox(
              height: height * 0.015,
            ),
            InkWell(
              onTap: () {
                Get.back();
              },
              child: Container(
                height: height * 0.042,
                width: width * 0.7,
                decoration: BoxDecoration(
                  color: Appcolors.forestGreen,
                  border: Border.all(color: Appcolors.forestGreen),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Center(
                  child: Text(
                    "Continue Shopping",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Appcolors.pureWhite,
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
