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
    final Trendingproductscontroller trendingproductscontroller =
        Get.put(Trendingproductscontroller());
    final ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());
    final RatingController ratingController = Get.put(RatingController());
    // Trendingproductscontroller trendingproductscontroller =
    //     Get.put(Trendingproductscontroller());

    return Container(
      width: double.infinity,
      // height: MediaQuery.of(context).size.width / 1.50,
      height: MediaQuery.of(context).size.width / 1.60,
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
                  style: TextStyle(
                    fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
                    fontWeight: FontWeight.bold,
                    color: Appcolors.black,
                  ),
                  textAlign: TextAlign.center,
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
              // GestureDetector(
              //   onTap: () {
              //     trendingproductscontroller.scrollToRight();
              //   },
              //   child: Transform.translate(
              //     offset: const Offset(-8, 8),
              //     child: const CircleAvatar(
              //       radius: 10,
              //       backgroundColor: Appcolors.black,
              //       child: Icon(
              //         Icons.arrow_forward,
              //         color: Appcolors.white,
              //         size: 16,
              //       ),
              //     ),
              //   ),
              // ),
            ],
          ),
          GetBuilder<Trendingproductscontroller>(
            init: Trendingproductscontroller(),
            builder: (controller) {
              return Obx(
                () => controller.isLoading.isTrue
                    ? const SizedBox(
                        // height: 200,
                        height: 150,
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
                          // height: ResponsiveInfo.isMobile(context) ? 200 : 200,
                          height: ResponsiveInfo.isMobile(context) ? 170 : 170,
                          child: ListView.builder(
                            controller:
                                trendingproductscontroller.scrollController,
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.fromLTRB(
                              ResponsiveInfo.isMobile(context) ? 10 : 15,
                              0,
                              ResponsiveInfo.isMobile(context) ? 10 : 15,
                              0,
                            ),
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
                                      ? 165
                                      : 195,
                                  child: Card(
                                    color: Appcolors.pureWhite,
                                    elevation: ResponsiveInfo.isMobile(context)
                                        ? 5
                                        : 10,
                                    shape: RoundedRectangleBorder(
                                      side: const BorderSide(
                                        color: Appcolors.grey,
                                        width: 1,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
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
                                                  width:
                                                      ResponsiveInfo.isMobile(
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
                                                    controller.productList[i]
                                                            .offerPercent
                                                            ?.toString() ??
                                                        '0',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontSize: ResponsiveInfo
                                                              .isMobile(context)
                                                          ? 7
                                                          : 10,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              // Wishlist in the trendingproductsection

                                              // IconButton(
                                              //   icon: Icon(
                                              //     controller.productList[i]
                                              //             .isWishlisted
                                              //         ? Icons.favorite
                                              //         : Icons.favorite_border,
                                              //     color: controller
                                              //             .productList[i]
                                              //             .isWishlisted
                                              //         ? Appcolors.red
                                              //         : Appcolors.black,
                                              //   ),
                                              //   onPressed: () {
                                              //     setState(() {
                                              //       if (controller
                                              //           .productList[i]
                                              //           .isWishlisted) {
                                              //         productDetailsController
                                              //             .deleteFromWishlist(
                                              //                 controller
                                              //                     .productList[
                                              //                         i]
                                              //                     .id);
                                              //       } else {
                                              //         productDetailsController
                                              //             .addToWishlist(
                                              //                 controller
                                              //                     .productList[
                                              //                         i]
                                              //                     .id);
                                              //       }
                                              //       controller.productList[i]
                                              //               .isWishlisted =
                                              //           !controller
                                              //               .productList[i]
                                              //               .isWishlisted;
                                              //       productDetailsController
                                              //           .productList
                                              //           .refresh();
                                              //     });
                                              //   },
                                              // ),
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
                                                    errorBuilder: (context,
                                                            error,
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
                                              left: 18,
                                              right: 12,
                                            ),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  controller.productList[i].name
                                                              .length >
                                                          9
                                                      ? '${controller.productList[i].name.substring(0, 7)}..'
                                                      : controller
                                                          .productList[i].name,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                    color: Appcolors.black,
                                                    fontSize:
                                                        ResponsiveInfo.isMobile(
                                                                context)
                                                            ? 13
                                                            : 15,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  textAlign: TextAlign.center,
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
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      product.price != null
                                                          ? "₹${double.parse(product.price.toStringAsFixed(1))}"
                                                          : "₹0",
                                                      maxLines: 2,
                                                      style: TextStyle(
                                                        fontSize: ResponsiveInfo
                                                                .isMobile(
                                                                    context)
                                                            ? 13
                                                            : 15,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                      textAlign:
                                                          TextAlign.center,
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
              );
            },
          ),
        ],
      ),
    );
  }
}
