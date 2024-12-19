import 'package:bricksnmix/Controller/home_controller/BannerController.dart';
import 'package:bricksnmix/Screens/search/category_search_page.dart';
import 'package:bricksnmix/Widgets/home_sections/banner_details/single_product_tile.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bricksnmix/Widgets/home_sections/banner_details/old_single_product_tile.dart';

class BannerDetailsPage extends StatelessWidget {
  final String bannerImage;
  const BannerDetailsPage({
    super.key,
    required this.bannerImage,
  });

  @override
  Widget build(BuildContext context) {
    final BannerController bannerController = Get.put(BannerController());
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Banner',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.only(
          top: 8.0,
          right: 12,
          left: 12,
          bottom: 8.0,
        ),
        child: Column(
          children: [
            // SizedBox(
            //   width: width * width,
            //   height: height * 0.06,
            //   child: TextFormField(
            //     decoration: InputDecoration(
            //       hintText: 'Search',
            //       border: OutlineInputBorder(
            //         borderRadius: BorderRadius.circular(9.0),
            //         borderSide: const BorderSide(
            //           color: Appcolors.grey,
            //           width: 1,
            //         ),
            //       ),
            //       filled: true,
            //       fillColor: Appcolors.pureWhite,
            //       suffixIcon: const Icon(Icons.search),
            //       focusedBorder: OutlineInputBorder(
            //         borderRadius: BorderRadius.circular(8.0),
            //         borderSide: const BorderSide(
            //           color: Appcolors.grey,
            //           style: BorderStyle.solid,
            //           width: 1,
            //         ),
            //       ),
            //       contentPadding: const EdgeInsets.symmetric(
            //         vertical: 8.0,
            //         horizontal: 10.0,
            //       ),
            //     ),
            //     onTap: () {
            //       Navigator.push(
            //         context,
            //         MaterialPageRoute(
            //           builder: (context) => const CategorySearchPage(),
            //         ),
            //       );
            //     },
            //   ),
            // ),
            // SizedBox(
            //   height: height * 0.02,
            // ),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: SizedBox(
                height: 100,
                width: MediaQuery.of(context).size.width,
                child: Image.network(
                  bannerImage,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Image.asset(
                    Assets.noImageAvailable,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: height * 0.02,
            ),
            Obx(() {
              return bannerController.isBannerProductLoading.isTrue
                  ? const Expanded(
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    )
                  : Expanded(
                      child: ListView.separated(
                        itemBuilder: (context, index) {
                          return SingleProductTile(index: index);
                        },
                        separatorBuilder: (context, index) => const SizedBox(
                          height: 15,
                        ),
                        itemCount: bannerController.bannerProductList.length,
                      ),
                    );
            })
            // Expanded(
            //   child: GridView.builder(
            //     itemCount: 6,
            //     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            //       crossAxisCount: 2,
            //       crossAxisSpacing: 4.0,
            //       mainAxisSpacing: 12.0,
            //       childAspectRatio: 0.65,
            //     ),
            //     itemBuilder: (BuildContext context, int index) {
            //       return const OldSingleProductTile();
            //     },
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
