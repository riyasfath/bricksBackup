import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/home_controller/FastMovingItemsController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingProductsController.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class FastMovingItems extends StatefulWidget {
  const FastMovingItems({
    super.key,
  });

  @override
  State<FastMovingItems> createState() => _FastMovingItemsState();
}

class _FastMovingItemsState extends State<FastMovingItems> {
  @override
  Widget build(BuildContext context) {
    final FastmovingItemsController fastmovingItemsController =
        Get.put(FastmovingItemsController());
    ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());
    final RatingController ratingController = Get.put(RatingController());
    Trendingproductscontroller trendingproductscontroller =
        Get.put(Trendingproductscontroller());

    return Column(
      children: [
        GetBuilder<FastmovingItemsController>(
          init: FastmovingItemsController(),
          builder: (controller) {
            return Obx(
              () => controller.isLoading.isTrue
                  ? const SizedBox(
                      height: 200,
                      child: Center(child: CircularProgressIndicator()),
                    )
                  : MediaQuery.removePadding(
                      context: context,
                      removeBottom: false,
                      removeLeft: false,
                      removeRight: false,
                      removeTop: false,
                      child: SizedBox(
                        width: double.infinity,
                        // height: ResponsiveInfo.isMobile(context) ? 165 : 165,
                        height: ResponsiveInfo.isMobile(context) ? 190 : 190,
                        child: ListView.builder(
                          controller:
                              fastmovingItemsController.scrollController,
                          scrollDirection: Axis.horizontal,
                          itemCount: controller.productList.length,
                          itemBuilder: (context, i) {
                            final product = controller.productList[i];
                            return GestureDetector(
                              onTap: () {
                                productDetailsController
                                    .getSingleProduct(product.id);
                                ratingController.getReviews(product.id);
                                productDetailsController
                                    .getSimilarProduct(product.id);
                                trendingproductscontroller.getAllProducts();
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ProductDetailsPage(
                                      prodId: product.id,
                                    ),
                                  ),
                                );
                              },
                              child: SizedBox(
                                width: ResponsiveInfo.isMobile(context)
                                    ? 130
                                    : 170,
                                height: ResponsiveInfo.isMobile(context)
                                    ? 180
                                    : 210,
                                child: Card(
                                  color: Appcolors.pureWhite,
                                  elevation:
                                      ResponsiveInfo.isMobile(context) ? 5 : 10,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    side: const BorderSide(
                                      color: Appcolors.grey,
                                      width: 1,
                                    ),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          left: 8.0,
                                          right: 5.0,
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: Container(
                                                width: ResponsiveInfo.isMobile(
                                                        context)
                                                    ? 40
                                                    : 50,
                                                padding: EdgeInsets.all(
                                                    ResponsiveInfo.isMobile(
                                                            context)
                                                        ? 3
                                                        : 5),
                                                decoration: BoxDecoration(
                                                  color: Appcolors.red,
                                                  border: Border.all(
                                                      color: Appcolors.red),
                                                  borderRadius:
                                                      const BorderRadius.all(
                                                          Radius.circular(5)),
                                                ),
                                                child: Text(
                                                  product.offerPercent
                                                          ?.toString() ??
                                                      '0',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize:
                                                        ResponsiveInfo.isMobile(
                                                                context)
                                                            ? 7
                                                            : 10,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            IconButton(
                                              icon: Icon(
                                                product.isWishlisted
                                                    ? Icons.favorite
                                                    : Icons.favorite_border,
                                                color: product.isWishlisted
                                                    ? Appcolors.red
                                                    : Appcolors.black,
                                              ),
                                              onPressed: () {
                                                setState(() {
                                                  if (product.isWishlisted) {
                                                    productDetailsController
                                                        .deleteFromWishlist(
                                                            product.id);
                                                  } else {
                                                    productDetailsController
                                                        .addToWishlist(
                                                            product.id);
                                                  }
                                                  product.isWishlisted =
                                                      !product.isWishlisted;
                                                  productDetailsController
                                                      .productList
                                                      .refresh();
                                                });
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                      Center(
                                        child: SizedBox(
                                          height: 70,
                                          width: 90,
                                          child: product.productImages
                                                      .isNotEmpty &&
                                                  product.productImages[0]
                                                      .imageUrl.isNotEmpty
                                              ? Image.network(
                                                  product.productImages[0]
                                                      .imageUrl,
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (context, error,
                                                          stackTrace) =>
                                                      Image.asset(Assets
                                                          .noImageAvailable),
                                                )
                                              : Image.asset(
                                                  Assets.noImageAvailable),
                                        ),
                                      ),
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 8.0,
                                            right: 12,
                                          ),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                product.name,
                                                maxLines: 2,
                                                style: TextStyle(
                                                  fontSize:
                                                      ResponsiveInfo.isMobile(
                                                              context)
                                                          ? 13
                                                          : 15,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                                textAlign: TextAlign.center,
                                              ),
                                              RatingBar.builder(
                                                initialRating:
                                                    product.productRating ??
                                                        0.0,
                                                minRating: 1,
                                                direction: Axis.horizontal,
                                                allowHalfRating: true,
                                                itemCount: 5,
                                                ignoreGestures: true,
                                                itemSize: 14,
                                                itemBuilder: (context, _) =>
                                                    const Icon(
                                                  Icons.star,
                                                  color: Appcolors.forestGreen,
                                                ),
                                                onRatingUpdate: (rating) {},
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    "\$ ${product.price}",
                                                    maxLines: 2,
                                                    style: TextStyle(
                                                      fontSize: ResponsiveInfo
                                                              .isMobile(context)
                                                          ? 13
                                                          : 15,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                  // InkWell(
                                                  //   onTap: () {
                                                  //     productDetailsController
                                                  //         .getMinimumQuantity(
                                                  //             controller
                                                  //                 .productList[
                                                  //                     i]
                                                  //                 .id);
                                                  //     showAddToCartFromHomeBottomSheet(
                                                  //       context,
                                                  //       controller
                                                  //           .productList[i]
                                                  //           .productImages[0]
                                                  //           .imageUrl,
                                                  //       controller
                                                  //           .productList[i]
                                                  //           .name,
                                                  //       controller
                                                  //           .productList[i]
                                                  //           .price,
                                                  //       controller
                                                  //           .productList[i].id,
                                                  //       controller
                                                  //           .productList[i]
                                                  //           .minOrderQuantity,
                                                  //       controller
                                                  //           .productList[i]
                                                  //           .productRating
                                                  //           .toString(),
                                                  //     );
                                                  //   },
                                                  //   child: Container(
                                                  //     height: 15,
                                                  //     width: 35,
                                                  //     decoration: BoxDecoration(
                                                  //       color: Appcolors
                                                  //           .forestGreen,
                                                  //       borderRadius:
                                                  //           BorderRadius
                                                  //               .circular(
                                                  //         2,
                                                  //       ),
                                                  //     ),
                                                  //     child: const Center(
                                                  //       child: Text(
                                                  //         "Add",
                                                  //         style: TextStyle(
                                                  //           color: Appcolors
                                                  //               .pureWhite,
                                                  //           fontSize: 10,
                                                  //           fontWeight:
                                                  //               FontWeight.bold,
                                                  //         ),
                                                  //       ),
                                                  //     ),
                                                  //   ),
                                                  // ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
            );
          },
        ),
      ],
    );
  }
}
