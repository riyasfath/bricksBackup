import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/home_controller/BannerController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingProductsController.dart';
import 'package:bricksnmix/Screens/cart/add_to_cart_bottom_sheet.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class SingleProductTile extends StatelessWidget {
  final int index;
  const SingleProductTile({
    super.key,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    String SERVER_URL = ApiConfig.baseUrl;
    final BannerController bannerController = Get.put(BannerController());
    final ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());
    Trendingproductscontroller trendingproductscontroller =
        Get.put(Trendingproductscontroller());
    final RatingController ratingController = Get.put(RatingController());
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return InkWell(
      onTap: () {
        productDetailsController.getSingleProduct(
          bannerController.bannerProductList[index].id,
        );
        productDetailsController.getSimilarProduct(
          bannerController.bannerProductList[index].id,
        );
        trendingproductscontroller.getAllProducts();
        ratingController.getReviews(
          bannerController.bannerProductList[index].id,
        );
        Get.to(
          () => ProductDetailsPage(
            prodId: bannerController.bannerProductList[index].id,
          ),
        );
      },
      child: Container(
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
          color: Appcolors.pureWhite,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Appcolors.shadowGrey),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Center(
                child: SizedBox(
                  height: 120,
                  width: 90,
                  child: bannerController.bannerProductList[index].productImages
                              .isNotEmpty &&
                          bannerController.bannerProductList[index]
                              .productImages[0].imageUrl.isNotEmpty
                      ? Image.network(
                          '$SERVER_URL${bannerController.bannerProductList[index].productImages[0].imageUrl}',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Image.asset(Assets.noImageAvailable),
                        )
                      : Image.asset(Assets.noImageAvailable),
                ),
              ),
              SizedBox(
                width: width * 0.015,
              ),
              SizedBox(
                height: height * height,
                width: width * 0.42,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: height * 0.010,
                    ),
                    Text(
                      bannerController.bannerProductList[index].name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(
                      height: height * 0.005,
                    ),
                    Text(
                      bannerController
                                  .bannerProductList[index].description.length >
                              15
                          ? '${bannerController.bannerProductList[index].description.substring(0, 15)}...'
                          : bannerController
                              .bannerProductList[index].description,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Appcolors.grey,
                      ),
                    ),
                    SizedBox(
                      height: height * 0.005,
                    ),
                    Row(
                      children: [
                        Text(
                          bannerController.bannerProductList[index].price
                              .toString(),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                        SizedBox(
                          width: width * 0.065,
                        ),
                        RatingBar.builder(
                          initialRating: bannerController
                                  .bannerProductList[index].productRating ??
                              0.0,
                          minRating: 1,
                          direction: Axis.horizontal,
                          allowHalfRating: true,
                          itemCount: 5,
                          ignoreGestures: true,
                          itemSize: 14,
                          itemBuilder: (context, _) => const Icon(
                            Icons.star,
                            color: Appcolors.forestGreen,
                          ),
                          onRatingUpdate: (rating) {},
                        ),
                        SizedBox(
                          width: width * 0.015,
                        ),
                        Text(
                          bannerController
                              .bannerProductList[index].productRating
                              .toString(),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: height * 0.02,
                    ),
                    InkWell(
                      onTap: () {
                        productDetailsController.getMinimumQuantity(
                          bannerController.bannerProductList[index].id,
                        );
                        showAddToCartFromHomeBottomSheet(
                          context,
                          bannerController.bannerProductList[0]
                              .productImages[index].imageUrl,
                          bannerController.bannerProductList[index].name,
                          bannerController.bannerProductList[index].price,
                          bannerController.bannerProductList[index].id,
                          bannerController
                              .bannerProductList[index].minOrderQuantity,
                          bannerController
                              .bannerProductList[index].productRating
                              .toString(),
                        );
                      },
                      child: Container(
                        height: height * 0.05,
                        // width: width * width,
                        decoration: BoxDecoration(
                          color: Appcolors.forestGreen,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Center(
                          child: Text(
                            "Add to Cart",
                            style: TextStyle(
                              color: Appcolors.pureWhite,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(
                width: width * 0.015,
              ),
              Expanded(
                child: Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: SizedBox(
                      height: height * 1,
                      width: 80,
                      child: bannerController.bannerProductList[index]
                              .offerProductImage.isNotEmpty
                          ? Image.network(
                              bannerController
                                  .bannerProductList[index].offerProductImage,
                              fit: BoxFit.fill,
                              errorBuilder: (context, error, stackTrace) =>
                                  Image.asset(Assets.noImageAvailable),
                            )
                          : Image.asset(Assets.noImageAvailable),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
