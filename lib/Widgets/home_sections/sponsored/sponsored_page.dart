import 'package:bricksnmix/Controller/home_controller/SponsorController.dart';
import 'package:bricksnmix/Screens/search/category_search_page.dart';
import 'package:bricksnmix/Widgets/home_sections/sponsored/single_product_tile.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SponsoredPage extends StatelessWidget {
  const SponsoredPage({super.key});

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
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
            SizedBox(
              width: width * width,
              height: height * 0.06,
              child: TextFormField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9.0),
                    borderSide: const BorderSide(
                      color: Appcolors.grey,
                      width: 1,
                    ),
                  ),
                  filled: true,
                  fillColor: Appcolors.pureWhite,
                  suffixIcon: const Icon(Icons.search),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: const BorderSide(
                      color: Appcolors.grey,
                      style: BorderStyle.solid,
                      width: 1,
                    ),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 8.0,
                    horizontal: 10.0,
                  ),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CategorySearchPage(),
                    ),
                  );
                },
              ),
            ),
            SizedBox(
              height: height * 0.01,
            ),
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
