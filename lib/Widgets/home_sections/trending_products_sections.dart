import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingProductsController.dart';
import 'package:bricksnmix/Screens/cart/add_to_cart_bottom_sheet.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class TrendingProductsSections extends StatefulWidget {
  const TrendingProductsSections({super.key});

  @override
  State<TrendingProductsSections> createState() =>
      _TrendingProductsSectionsState();
}

class _TrendingProductsSectionsState extends State<TrendingProductsSections> {
  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    final Trendingproductscontroller trendingproductscontroller =
        Get.put(Trendingproductscontroller());
    final ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());
    final RatingController ratingController = Get.put(RatingController());
    // Trendingproductscontroller trendingproductscontroller =
    //     Get.put(Trendingproductscontroller());

    return Obx(() {
      if (trendingproductscontroller.isLoading.isTrue) {
        return const SizedBox(
          // height: 200,
          height: 150,
          child: Center(child: CircularProgressIndicator()),
        );
      }

      if (trendingproductscontroller.productList.isEmpty) {
        return const SizedBox();
      }

      return Container(
        width: double.infinity,
        // height: MediaQuery.of(context).size.width / 1.50,
        height: height * 0.29,
        color: Appcolors.forestGreenDisableColor,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding:
                      EdgeInsets.all(ResponsiveInfo.isMobile(context) ? 8 : 12),
                  child: Text(
                    "Trending Products",
                    maxLines: 1,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Appcolors.black,
                    ),
                    textAlign: TextAlign.center,
                    textScaler: TextScaler.linear(
                      MediaQuery.of(context).textScaler.scale(1.0),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    trendingproductscontroller.scrollToRight();
                  },
                  child: Transform.translate(
                    offset: const Offset(-8, 10),
                    child: const Icon(
                      Icons.arrow_forward_ios,
                      color: Appcolors.textGrey,
                      size: 17,
                    ),
                  ),
                ),
              ],
            ),
            MediaQuery.removePadding(
              context: context,
              removeBottom: false,
              removeLeft: false,
              removeRight: false,
              removeTop: false,
              child: SizedBox(
                width: double.infinity,
                // height: ResponsiveInfo.isMobile(context) ? 200 : 200,
                // height: ResponsiveInfo.isMobile(context) ? 170 : 170,
                height: height * 0.22,
                child: ListView.builder(
                  controller: trendingproductscontroller.scrollController,
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.fromLTRB(
                    ResponsiveInfo.isMobile(context) ? 10 : 15,
                    0,
                    ResponsiveInfo.isMobile(context) ? 10 : 15,
                    0,
                  ),
                  itemCount: trendingproductscontroller.productList.length,
                  itemBuilder: (context, i) {
                    final product = trendingproductscontroller.productList[i];
                    return GestureDetector(
                      onTap: () {
                        productDetailsController.getSingleProduct(product.id);
                        ratingController.getReviews(product.id);
                        productDetailsController.getSimilarProduct(product.id);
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
                        width: ResponsiveInfo.isMobile(context) ? 130 : 170,
                        height: ResponsiveInfo.isMobile(context) ? 165 : 195,
                        child: Card(
                          color: Appcolors.pureWhite,
                          elevation: ResponsiveInfo.isMobile(context) ? 5 : 10,
                          shape: RoundedRectangleBorder(
                            side: const BorderSide(
                              color: Appcolors.grey,
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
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
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: ResponsiveInfo.isMobile(context)
                                            ? 40
                                            : 50,
                                        padding: EdgeInsets.all(
                                            ResponsiveInfo.isMobile(context)
                                                ? 3
                                                : 5),
                                        decoration: BoxDecoration(
                                          color: Appcolors.red,
                                          border:
                                              Border.all(color: Appcolors.red),
                                          borderRadius: const BorderRadius.all(
                                            Radius.circular(5),
                                          ),
                                        ),
                                        child: Text(
                                          trendingproductscontroller
                                                  .productList[i].offerPercent
                                                  ?.toString() ??
                                              '0',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize:
                                                ResponsiveInfo.isMobile(context)
                                                    ? 7
                                                    : 10,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                    // Wishlist in the trendingproductsection

                                    IconButton(
                                      icon: Icon(
                                        trendingproductscontroller
                                                .productList[i].isWishlisted
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        color: trendingproductscontroller
                                                .productList[i].isWishlisted
                                            ? Appcolors.red
                                            : Appcolors.black,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          if (trendingproductscontroller
                                              .productList[i].isWishlisted) {
                                            productDetailsController
                                                .deleteFromWishlist(
                                                    trendingproductscontroller
                                                        .productList[i].id);
                                          } else {
                                            productDetailsController
                                                .addToWishlist(
                                                    trendingproductscontroller
                                                        .productList[i].id);
                                          }
                                          trendingproductscontroller
                                                  .productList[i].isWishlisted =
                                              !trendingproductscontroller
                                                  .productList[i].isWishlisted;
                                          productDetailsController.productList
                                              .refresh();
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: height * 0.08,
                                width: width * 0.2,
                                child: product.productImages.isNotEmpty &&
                                        product.productImages[0].imageUrl
                                            .isNotEmpty
                                    ? Image.network(
                                        product.productImages[0].imageUrl,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) =>
                                                Image.asset(
                                                    Assets.noImageAvailable),
                                      )
                                    : Image.asset(Assets.noImageAvailable),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    left: 18,
                                    right: 12,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        trendingproductscontroller
                                                    .productList[i]
                                                    .name
                                                    .length >
                                                9
                                            ? '${trendingproductscontroller.productList[i].name.substring(0, 7)}..'
                                            : trendingproductscontroller
                                                .productList[i].name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Appcolors.black,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.center,
                                        textScaler: TextScaler.linear(
                                          MediaQuery.of(context)
                                              .textScaler
                                              .scale(1.0),
                                        ),
                                      ),
                                      // RatingBar.builder(
                                      //   initialRating: controller
                                      //           .productList[i]
                                      //           .productRating ??
                                      //       0.0,
                                      //   minRating: 1,
                                      //   direction: Axis.horizontal,
                                      //   allowHalfRating: true,
                                      //   itemCount: 5,
                                      //   ignoreGestures: true,
                                      //   itemSize: 14,
                                      //   itemBuilder: (context, _) =>
                                      //       const Icon(
                                      //     Icons.star,
                                      //     color:
                                      //         Appcolors.forestGreen,
                                      //   ),
                                      //   onRatingUpdate: (rating) {},
                                      // ),
                                      // Text(
                                      //   '(${controller.productList[i].productReviewCount} Reviews)',
                                      //   style: const TextStyle(
                                      //     fontSize: 10,
                                      //     color: Appcolors.textGrey,
                                      //     fontWeight: FontWeight.bold,
                                      //   ),
                                      // ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "₹${double.parse(product.price.toStringAsFixed(1))}",
                                            maxLines: 2,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                            ),
                                            textAlign: TextAlign.center,
                                            textScaler: TextScaler.linear(
                                              MediaQuery.of(context)
                                                  .textScaler
                                                  .scale(1.0),
                                            ),
                                          ),
                                          // add to cart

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
                                          //           .productList[i]
                                          //           .id,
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
                                          //     decoration:
                                          //         BoxDecoration(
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
                                          //               FontWeight
                                          //                   .bold,
                                          //         ),
                                          //       ),
                                          //     ),
                                          //   ),
                                          // ),
                                        ],
                                      ),
                                      const Spacer(),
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
          ],
        ),
      );
    });
  }
}
