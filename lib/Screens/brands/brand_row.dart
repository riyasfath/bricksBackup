import 'package:bricksnmix/Controller/home_controller/BrandController.dart';
import 'package:bricksnmix/Screens/brands/brand_product_section.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BrandRow extends StatelessWidget {
  final int index;
  const BrandRow({
    super.key,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    double containerHeight = 100;
    double avatarSize = ResponsiveInfo.isMobile(context) ? 50 : 60;
    final Brandcontroller brandController = Get.put(Brandcontroller());
    String SERVER_URL = ApiConfig.baseUrl;

    return SafeArea(
      child: SizedBox(
        width: double.infinity,
        height: containerHeight + 20,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text(
            //   "Brands",
            //   maxLines: 1,
            //   style: TextStyle(
            //     color: Appcolors.black,
            //     fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
            //     fontWeight: FontWeight.bold,
            //   ),
            //   textAlign: TextAlign.start,
            // ),
            Obx(
              () => brandController.isBrandApiLoading.isTrue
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
                          itemCount: brandController.brandsListList.length,
                          itemBuilder: (context, i) {
                            final brand = brandController.brandsListList[i];
                            final imageUri = brand.image;
                            final isValidUri =
                                imageUri != null && imageUri.isNotEmpty;

                            return InkWell(
                              onTap: () {
                                brandController.selectedIndex.value = i;

                                brandController.getProductWithBrand(
                                  brandController.brandsListList[i].brandId,
                                );
                                Get.to(() => BrandProductSection(
                                      index: brandController
                                          .brandsListList[i].brandId,
                                    ));
                              },
                              child: SizedBox(
                                width: avatarSize + 20,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Obx(() {
                                      return Container(
                                        height: avatarSize + 20,
                                        width: avatarSize + 15,
                                        decoration: BoxDecoration(
                                          color: Appcolors.pureWhite,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          boxShadow: [
                                            BoxShadow(
                                              color: brandController
                                                          .selectedIndex
                                                          .value ==
                                                      i
                                                  ? Appcolors.royalBlue
                                                  : Appcolors.textGrey
                                                      .withOpacity(0.3),
                                              blurRadius: 3,
                                              spreadRadius: 0.5,
                                              offset: const Offset(0, 1),
                                            ),
                                          ],
                                          border: Border.all(
                                            color: brandController
                                                        .selectedIndex.value ==
                                                    i
                                                ? Appcolors.royalBlue
                                                : Appcolors.textGrey
                                                    .withOpacity(0.4),
                                            width: 1.5,
                                          ),
                                        ),
                                        child: isValidUri
                                            ? Center(
                                                child: SizedBox(
                                                  width: 30,
                                                  height: 30,
                                                  child: Image.network(
                                                    imageUri,
                                                    fit: BoxFit.fill,
                                                    errorBuilder: (context,
                                                        error, stackTrace) {
                                                      return Image.asset(
                                                        Assets.noImageAvailable,
                                                        fit: BoxFit.cover,
                                                      );
                                                    },
                                                  ),
                                                ),
                                              )
                                            : Image.asset(
                                                Assets.noImageAvailable,
                                                fit: BoxFit.cover,
                                              ),
                                      );
                                    })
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
