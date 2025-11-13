import 'package:bricksnmix/Controller/home_controller/SponsorController.dart';
import 'package:bricksnmix/Widgets/home_sections/sponsored/single_product_tile.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SponsoredPage extends StatelessWidget {
  const SponsoredPage({super.key});

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var height = screenSize.height;
    final SponsorController sponsorController = Get.put(SponsorController());

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Sponsored',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const Row(
              children: [
                Text(
                  "Products",
                  style: TextStyle(
                    color: Appcolors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: height * 0.01,
            ),
            Obx(() {
              if (sponsorController.isSponsorProductLoading.isTrue) {
                return const Expanded(
                  child: Center(child: CircularProgressIndicator()),
                );
              } else {
                if (sponsorController.sponsorProductList.isEmpty) {
                  return const Expanded(
                    child: Center(
                      child: Text(
                        "No Product Found",
                        style: TextStyle(
                          color: Appcolors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                } else {
                  return Expanded(
                    child: ListView.separated(
                      itemBuilder: (context, index) {
                        return SingleSponsorProductTile(index: index);
                      },
                      separatorBuilder: (context, index) => const SizedBox(
                        height: 15,
                      ),
                      itemCount: sponsorController.sponsorProductList.length,
                    ),
                  );
                }
              }
            })
          ],
        ),
      ),
    );
  }
}
