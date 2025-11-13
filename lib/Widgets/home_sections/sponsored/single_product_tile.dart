import 'package:bricksnmix/Controller/home_controller/SponsorController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleSponsorProductTile extends StatelessWidget {
  final int index;
  const SingleSponsorProductTile({
    super.key,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    String SERVER_URL = ApiConfig.baseUrl;
    final SponsorController sponsorController = Get.put(SponsorController());
    var sponsorList = sponsorController.sponsorProductList[index];
    return Container(
      height: height * 0.2,
      width: width * width,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Appcolors.black.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(1, 5),
          ),
        ],
        gradient: const LinearGradient(
          colors: [
            Appcolors.black,
            Appcolors.forestGreen,
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Appcolors.shadowGrey),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: 12,
              top: 8,
              right: 8,
              bottom: 8,
            ),
            child: SizedBox(
              height: height * height,
              width: width * 0.45,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    sponsorController.sponsorProductList[index].name,
                    style: const TextStyle(
                      color: Appcolors.pureWhite,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    sponsorController.sponsorProductList[index].name,
                    style: const TextStyle(
                      color: Appcolors.pureWhite,
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                    ),
                  ),
                  SizedBox(
                    height: height * 0.02,
                  ),
                  const Text(
                    "Starting From",
                    style: TextStyle(
                      color: Appcolors.pureWhite,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    // sponsorController.sponsorProductList[index].price
                    //     .toString(),
                    "₹ ${double.parse(sponsorController.sponsorProductList[index].price.toString())}",
                    style: const TextStyle(
                      color: Appcolors.pureWhite,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Center(
            child: SizedBox(
              width: width * 0.2,
              height: height * height,
              child: Image.network(
                fit: BoxFit.contain,
                '$SERVER_URL${sponsorController.sponsorProductList[index].productImages[0].imageUrl}',
                errorBuilder: (context, error, stackTrace) =>
                    Image.asset(Assets.noImageAvailable),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
