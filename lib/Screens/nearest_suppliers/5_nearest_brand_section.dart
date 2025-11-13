import 'package:bricksnmix/Controller/home_controller/BrandController.dart';
import 'package:bricksnmix/Controller/home_controller/NearestController.dart';
import 'package:bricksnmix/Screens/brands/brand_product_section.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NearestBrandSection extends StatelessWidget {
  final List<dynamic> productList;
  const NearestBrandSection({super.key, required this.productList});

  @override
  Widget build(BuildContext context) {
    double containerHeight = 100;
    double avatarSize = ResponsiveInfo.isMobile(context) ? 50 : 60;
    final NearestSuppliersController nearestSuppliersController =
        Get.put(NearestSuppliersController());
    final Brandcontroller brandcontroller = Get.put(Brandcontroller());
    String SERVER_URL = ApiConfig.baseUrl;

    return SafeArea(
      child: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Brands",
              maxLines: 1,
              style: TextStyle(
                color: Appcolors.black,
                fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.start,
            ),
            Obx(
              () => nearestSuppliersController.supplierBrandLoading.isTrue
                  ? const SizedBox(
                      height: 200,
                      child: Center(child: CircularProgressIndicator()),
                    )
                  : SizedBox(
                      height: containerHeight,
                      child: MediaQuery.removePadding(
                        context: context,
                        removeBottom: false,
                        removeLeft: false,
                        removeRight: false,
                        removeTop: false,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: nearestSuppliersController
                              .supplierBrandList.length,
                          itemBuilder: (context, index) {
                            final brand = nearestSuppliersController
                                .supplierBrandList[index];
                            final imageUri = brand.image;
                            final isValidUri =
                                imageUri != null && imageUri.isNotEmpty;
                            return InkWell(
                              onTap: () {
                                brandcontroller.getProductWithBrand(
                                  productList[index].brandId,
                                );
                                Get.to(() => BrandProductSection(
                                      index: index,
                                    ));
                              },
                              child: SizedBox(
                                width: avatarSize + 20,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: avatarSize + 20,
                                      width: avatarSize + 15,
                                      decoration: BoxDecoration(
                                        color: Appcolors.pureWhite,
                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Appcolors.textGrey
                                                .withOpacity(0.3),
                                            blurRadius: 5,
                                            spreadRadius: 2,
                                            offset: const Offset(0, 3),
                                          ),
                                        ],
                                        border: Border.all(
                                          color: Appcolors.textGrey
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
                                                  errorBuilder: (context, error,
                                                      stackTrace) {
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
                                    )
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
