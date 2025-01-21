import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/home_controller/BrandController.dart';
import 'package:bricksnmix/Screens/cart/add_to_cart_bottom_sheet.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class BrandProductListSection extends StatefulWidget {
  final String brandId;
  const BrandProductListSection({super.key, required this.brandId});

  @override
  State<BrandProductListSection> createState() =>
      _BrandProductListSectionState();
}

class _BrandProductListSectionState extends State<BrandProductListSection> {
  Brandcontroller brandController = Get.put(Brandcontroller());
  ProductDetailsController productDetailsController =
      Get.put(ProductDetailsController());
  final RatingController ratingController = Get.put(RatingController());
  String SERVER_URL = ApiConfig.baseUrl;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (brandController.isbrandProductLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (brandController.brandProductList.isEmpty) {
        return const Center(
          child: Text(
            'No Product Available For this Brand !!',
            style: TextStyle(
              color: Appcolors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      }

      const int columns = 3;
      int rows = (brandController.brandProductList.length <= columns) ? 1 : 3;

      return SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (int i = 0;
                        i <
                            (brandController.brandProductList.length /
                                    (rows * columns))
                                .ceil();
                        i++)
                      Column(
                        children: [
                          for (int row = 0; row < rows; row++)
                            SizedBox(
                              height:
                                  ResponsiveInfo.isMobile(context) ? 220 : 220,
                              width: MediaQuery.of(context).size.width,
                              child: GridView.builder(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: columns,
                                  crossAxisSpacing: 0.2,
                                  mainAxisSpacing: 0.2,
                                  childAspectRatio: 0.65,
                                ),
                                itemCount: columns,
                                itemBuilder: (context, index) {
                                  var product =
                                      brandController.brandProductList[index];
                                  int categoryIndex = i * columns * rows +
                                      row * columns +
                                      index;
                                  if (categoryIndex <
                                      brandController.brandProductList.length) {
                                    return GestureDetector(
                                      onTap: () {
                                        productDetailsController
                                            .getSingleProduct(product.id);
                                        ratingController.getReviews(product.id);
                                        productDetailsController
                                            .getSimilarProduct(product.id);

                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                ProductDetailsPage(
                                                    prodId: product.id),
                                          ),
                                        );
                                      },
                                      child: Card(
                                        color: Appcolors.pureWhite,
                                        elevation:
                                            ResponsiveInfo.isMobile(context)
                                                ? 5
                                                : 10,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          side: const BorderSide(
                                              color: Appcolors.grey, width: 1),
                                        ),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 8.0, right: 5.0),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  // remove expanded. if wishlist uncomment add expanded widget here
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
                                                    child: Container(
                                                      width: ResponsiveInfo
                                                              .isMobile(context)
                                                          ? 40
                                                          : 50,
                                                      padding: EdgeInsets.all(
                                                          ResponsiveInfo
                                                                  .isMobile(
                                                                      context)
                                                              ? 3
                                                              : 5),
                                                      decoration: BoxDecoration(
                                                        color: Appcolors.red,
                                                        border: Border.all(
                                                            color:
                                                                Appcolors.red),
                                                        borderRadius:
                                                            const BorderRadius
                                                                .all(
                                                                Radius.circular(
                                                                    5)),
                                                      ),
                                                      child: Text(
                                                        product.offerPercent
                                                                ?.toString() ??
                                                            '0',
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextStyle(
                                                          fontSize: ResponsiveInfo
                                                                  .isMobile(
                                                                      context)
                                                              ? 7
                                                              : 10,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  // IconButton(
                                                  //   icon: Icon(
                                                  //     product.isWishlisted
                                                  //         ? Icons.favorite
                                                  //         : Icons
                                                  //             .favorite_border,
                                                  //     color:
                                                  //         product.isWishlisted
                                                  //             ? Appcolors.red
                                                  //             : Appcolors.black,
                                                  //   ),
                                                  //   onPressed: () {
                                                  //     setState(() {
                                                  //       if (product
                                                  //           .isWishlisted) {
                                                  //         productDetailsController
                                                  //             .deleteFromWishlist(
                                                  //                 product.id);
                                                  //       } else {
                                                  //         productDetailsController
                                                  //             .addToWishlist(
                                                  //                 product.id);
                                                  //       }
                                                  //       product.isWishlisted =
                                                  //           !product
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
                                                child: Uri.tryParse(product
                                                                .productImages[
                                                                    0]
                                                                .imageUrl)
                                                            ?.isAbsolute ==
                                                        false
                                                    ? Image.network(
                                                        '$SERVER_URL${product.productImages[0].imageUrl}',
                                                        fit: BoxFit.cover,
                                                        errorBuilder: (context,
                                                                error,
                                                                stackTrace) =>
                                                            Image.asset(Assets
                                                                .noImageAvailable),
                                                      )
                                                    : Image.asset(Assets
                                                        .noImageAvailable),
                                              ),
                                            ),
                                            Expanded(
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 18, right: 12),
                                                child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        product.name.length > 9
                                                            ? '${product.name.substring(0, 7)}..'
                                                            : product.name,
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: TextStyle(
                                                          color:
                                                              Appcolors.black,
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
                                                      // RatingBar.builder(
                                                      //   initialRating: product
                                                      //           .productRating ??
                                                      //       0.0,
                                                      //   minRating: 1,
                                                      //   direction:
                                                      //       Axis.horizontal,
                                                      //   allowHalfRating: true,
                                                      //   itemCount: 5,
                                                      //   ignoreGestures: true,
                                                      //   itemSize: 10,
                                                      //   itemBuilder: (context,
                                                      //           _) =>
                                                      //       const Icon(
                                                      //           Icons.star,
                                                      //           color: Appcolors
                                                      //               .forestGreen),
                                                      //   onRatingUpdate:
                                                      //       (rating) {},
                                                      // ),
                                                      // Text(
                                                      //   '(${product.productReviewCount} Reviews)',
                                                      //   style: const TextStyle(
                                                      //     fontSize: 10,
                                                      //     color: Appcolors
                                                      //         .textGrey,
                                                      //     fontWeight:
                                                      //         FontWeight.bold,
                                                      //   ),
                                                      // ),
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Text(
                                                            product.price !=
                                                                    null
                                                                ? "₹ ${double.parse(product.price.toStringAsFixed(1))}"
                                                                : "₹ 0",
                                                            maxLines: 2,
                                                            style: TextStyle(
                                                              fontSize: ResponsiveInfo
                                                                      .isMobile(
                                                                          context)
                                                                  ? 13
                                                                  : 15,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                            textAlign: TextAlign
                                                                .center,
                                                          ),

                                                          // Add to cart

                                                          // Flexible(
                                                          //   child: InkWell(
                                                          //     onTap: () {
                                                          //       productDetailsController
                                                          //           .getMinimumQuantity(
                                                          //               product
                                                          //                   .id);
                                                          //       showAddToCartFromHomeBottomSheet(
                                                          //         context,
                                                          //         product
                                                          //             .productImages[
                                                          //                 0]
                                                          //             .imageUrl,
                                                          //         product.name,
                                                          //         product.price,
                                                          //         product.id,
                                                          //         product
                                                          //             .minOrderQuantity,
                                                          //         product
                                                          //             .productRating
                                                          //             .toString(),
                                                          //       );
                                                          //     },
                                                          //     child: Container(
                                                          //       height: 15,
                                                          //       width: 30,
                                                          //       // width:
                                                          //       //     double.infinity,
                                                          //       decoration:
                                                          //           BoxDecoration(
                                                          //         color: Appcolors
                                                          //             .forestGreen,
                                                          //         borderRadius:
                                                          //             BorderRadius
                                                          //                 .circular(
                                                          //                     2),
                                                          //       ),
                                                          //       child:
                                                          //           const Center(
                                                          //         child: Text(
                                                          //           "Add",
                                                          //           style:
                                                          //               TextStyle(
                                                          //             color: Appcolors
                                                          //                 .pureWhite,
                                                          //             fontSize:
                                                          //                 10,
                                                          //             fontWeight:
                                                          //                 FontWeight
                                                          //                     .bold,
                                                          //           ),
                                                          //         ),
                                                          //       ),
                                                          //     ),
                                                          //   ),
                                                          // ),
                                                        ],
                                                      ),
                                                    ]),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  } else {
                                    return Container();
                                  }
                                },
                              ),
                            ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
