import 'package:bricksnmix/Controller/home_controller/OfferProductController.dart';
import 'package:bricksnmix/Widgets/home_sections/offer_page/offer_page.dart';
import 'package:bricksnmix/Widgets/home_sections/offer_page/search_banner.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OfferBannerPage extends StatelessWidget {
  const OfferBannerPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    String SERVER_URL = ApiConfig.baseUrl;
    var screenSize = MediaQuery.of(context).size;
    var height = screenSize.height;
    final OfferProductController offerProductController =
        Get.put(OfferProductController());
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Offers',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Appcolors.black,
          ),
        ),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            SizedBox(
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
                      builder: (context) => const BannerSearchPage(),
                    ),
                  );
                },
              ),
            ),
            SizedBox(
              height: height * 0.02,
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: SizedBox(
                height: 100,
                width: MediaQuery.of(context).size.width,
                child: Image.network(
                  '$SERVER_URL${offerProductController.productList[0].offerBanner}',
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    }
                    return Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                (loadingProgress.expectedTotalBytes ?? 1)
                            : null,
                      ),
                    );
                  },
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
            Expanded(
              child: Container(
                color: Appcolors.buttonDisableColor,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      const Row(
                        children: [
                          // Text(
                          //   "Offer Sales",
                          //   style: TextStyle(
                          //     fontSize: 18,
                          //     fontWeight: FontWeight.bold,
                          //     color: Appcolors.black,
                          //   ),
                          // ),
                        ],
                      ),
                      SizedBox(height: height * 0.01),
                      Obx(() {
                        if (offerProductController.isLoading.isTrue) {
                          return const Expanded(
                            child: Center(child: CircularProgressIndicator()),
                          );
                        } else {
                          return Expanded(
                            child: GridView.builder(
                              itemCount:
                                  offerProductController.productList.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 2.0,
                                mainAxisSpacing: 2.0,
                                childAspectRatio: 0.71,
                              ),
                              itemBuilder: (BuildContext context, int index) {
                                return OfferProductPage(index: index);
                              },
                            ),
                          );
                        }
                      })
                    ],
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
