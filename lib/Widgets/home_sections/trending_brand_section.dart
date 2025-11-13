import 'package:bricksnmix/Controller/home_controller/TrendingBrandController.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TrendingBrandSection extends StatelessWidget {
  final List<dynamic> productList;

  const TrendingBrandSection({super.key, required this.productList});

  @override
  Widget build(BuildContext context) {
    double containerHeight = 100;
    double avatarSize = ResponsiveInfo.isMobile(context) ? 50 : 60;

    double textFontSize = ResponsiveInfo.isMobile(context) ? 10 : 12;

    final TrendingBrandController trendingBrandController =
        Get.put(TrendingBrandController());

    return SafeArea(
      child: SizedBox(
        width: double.infinity,
        height: containerHeight + 20,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Trending Brands".tr,
              maxLines: 1,
              style: TextStyle(
                color: Appcolors.black,
                fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.start,
            ),
            Obx(
              () => trendingBrandController.isLoading.isTrue
                  ? const SizedBox(
                      height: 200,
                      child: Center(child: CircularProgressIndicator()),
                    )
                  : Expanded(
                      child: MediaQuery.removePadding(
                        context: context,
                        removeBottom: false,
                        removeLeft: false,
                        removeRight: false,
                        removeTop: false,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: productList.length,
                          itemBuilder: (context, i) {
                            final imageUri =
                                trendingBrandController.productList[i].image;
                            final isValidUri =
                                imageUri != null && imageUri.isNotEmpty;
                            return InkWell(
                              onTap: () {
                                trendingBrandController
                                    .getProductByBrandId(productList[i].id);
                              },
                              child: SizedBox(
                                width: avatarSize + 20,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: avatarSize,
                                      width: avatarSize,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: const Color.fromARGB(
                                              255, 128, 233, 152),
                                          width: 2.40,
                                        ),
                                      ),
                                      child: ClipOval(
                                        child: isValidUri
                                            ? Image.network(
                                                // '$SERVER_URL$imageUri',
                                                imageUri,
                                                height: 10,
                                                width: 10,
                                                errorBuilder: (context, error,
                                                    stackTrace) {
                                                  return Image.asset(
                                                    Assets.noImageAvailable,
                                                    fit: BoxFit.cover,
                                                  );
                                                },
                                              )
                                            : Image.asset(
                                                Assets.noImageAvailable,
                                                fit: BoxFit.cover,
                                              ),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      productList[i].brandName,
                                      maxLines: 2,
                                      style: TextStyle(
                                        fontSize: textFontSize,
                                        fontWeight: FontWeight.bold,
                                        color: const Color.fromARGB(
                                            255, 17, 61, 18),
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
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
