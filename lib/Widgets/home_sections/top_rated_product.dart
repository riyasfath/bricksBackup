import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/home_controller/TopRatedProductController.dart';
import 'package:bricksnmix/Screens/cart/add_to_cart_bottom_sheet.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class TopRatedProductSections extends StatefulWidget {
  const TopRatedProductSections({super.key});

  @override
  State<TopRatedProductSections> createState() =>
      _TopRatedProductSectionsState();
}

class _TopRatedProductSectionsState extends State<TopRatedProductSections> {
  TopRatedController topratedproductscontroller = Get.put(TopRatedController());
  ProductDetailsController productDetailsController =
      Get.put(ProductDetailsController());

  final RatingController ratingController = Get.put(RatingController());
  String SERVER_URL = ApiConfig.baseUrl;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (topratedproductscontroller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (topratedproductscontroller.productList.isEmpty) {
        // return const Center(child: Text('Not found'));
        return const SizedBox();
      }

      const int columns = 3;
      int rows =
          (topratedproductscontroller.productList.length <= columns) ? 1 : 2;

      return Container(
        width: double.infinity,
        color: Appcolors.buttonDisableColor,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Top Rated Products",
                    style: TextStyle(
                      color: Appcolors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Transform.translate(
                      offset: const Offset(-5, 4),
                      child: const Icon(
                        Icons.arrow_forward_ios,
                        color: Appcolors.textGrey,
                        size: 17,
                      ),
                    ),
                  ),
                  // GestureDetector(
                  //   onTap: () {
                  //     topratedproductscontroller.scrollToRight();
                  //   },
                  //   child: Transform.translate(
                  //     offset: const Offset(-5, 3),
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
              const SizedBox(height: 5),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (int i = 0;
                        i <
                            (topratedproductscontroller.productList.length /
                                    (rows * columns))
                                .ceil();
                        i++)
                      Column(
                        children: [
                          for (int row = 0; row < rows; row++)
                            SizedBox(
                              // height:
                              //     ResponsiveInfo.isMobile(context) ? 220 : 220,
                              height:
                                  ResponsiveInfo.isMobile(context) ? 180 : 180,
                              width: MediaQuery.of(context).size.width,
                              child: GridView.builder(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: columns,
                                  crossAxisSpacing: 0.4,
                                  mainAxisSpacing: 0.2,
                                  childAspectRatio: 0.60,
                                ),
                                itemCount: columns,
                                itemBuilder: (context, index) {
                                  int categoryIndex = i * columns * rows +
                                      row * columns +
                                      index;
                                  if (categoryIndex <
                                      topratedproductscontroller
                                          .productList.length) {
                                    return GestureDetector(
                                      onTap: () {
                                        productDetailsController
                                            .getSingleProduct(
                                                topratedproductscontroller
                                                    .productList[i].id);
                                        ratingController.getReviews(
                                            topratedproductscontroller
                                                .productList[i].id);
                                        productDetailsController
                                            .getSimilarProduct(
                                                topratedproductscontroller
                                                    .productList[i].id);
                                        topratedproductscontroller
                                            .getAllProducts();
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                ProductDetailsPage(
                                                    prodId:
                                                        topratedproductscontroller
                                                            .productList[i].id),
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
                                                        topratedproductscontroller
                                                                .productList[i]
                                                                .offerPercent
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
                                                  Expanded(
                                                    child: IconButton(
                                                      icon: Icon(
                                                        topratedproductscontroller
                                                                .productList[i]
                                                                .isWishlisted
                                                            ? Icons.favorite
                                                            : Icons
                                                                .favorite_border,
                                                        color:
                                                            topratedproductscontroller
                                                                    .productList[
                                                                        i]
                                                                    .isWishlisted
                                                                ? Appcolors.red
                                                                : Appcolors
                                                                    .black,
                                                      ),
                                                      onPressed: () {
                                                        setState(() {
                                                          if (topratedproductscontroller
                                                              .productList[i]
                                                              .isWishlisted) {
                                                            productDetailsController
                                                                .deleteFromWishlist(
                                                                    topratedproductscontroller
                                                                        .productList[
                                                                            i]
                                                                        .id);
                                                          } else {
                                                            productDetailsController
                                                                .addToWishlist(
                                                                    topratedproductscontroller
                                                                        .productList[
                                                                            i]
                                                                        .id);
                                                          }
                                                          topratedproductscontroller
                                                                  .productList[i]
                                                                  .isWishlisted =
                                                              !topratedproductscontroller
                                                                  .productList[
                                                                      i]
                                                                  .isWishlisted;
                                                          productDetailsController
                                                              .productList
                                                              .refresh();
                                                        });
                                                      },
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Center(
                                              child: SizedBox(
                                                height: 70,
                                                width: 90,
                                                child: Uri.tryParse(topratedproductscontroller
                                                                .productList[i]
                                                                .productImages[
                                                                    0]
                                                                .imageUrl)
                                                            ?.isAbsolute ==
                                                        false
                                                    ? Image.network(
                                                        '$SERVER_URL${topratedproductscontroller.productList[i].productImages[0].imageUrl}',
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
                                                        topratedproductscontroller
                                                                    .productList[
                                                                        i]
                                                                    .name
                                                                    .length >
                                                                9
                                                            ? '${topratedproductscontroller.productList[i].name.substring(0, 7)}..'
                                                            : topratedproductscontroller
                                                                .productList[i]
                                                                .name,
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
                                                      //   initialRating:
                                                      //       topratedproductscontroller
                                                      //               .productList[
                                                      //                   i]
                                                      //               .productRating ??
                                                      //           0.0,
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
                                                      //   '(${topratedproductscontroller.productList[i].productReviewCount} Reviews)',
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
                                                            topratedproductscontroller
                                                                        .productList[
                                                                            i]
                                                                        .price !=
                                                                    null
                                                                ? "₹${double.parse(topratedproductscontroller.productList[i].price.toStringAsFixed(1))}"
                                                                : "₹0",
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
                                                          // Flexible(
                                                          //   child: InkWell(
                                                          //     onTap: () {
                                                          //       productDetailsController
                                                          //           .getMinimumQuantity(
                                                          //               topratedproductscontroller
                                                          //                   .productList[i]
                                                          //                   .id);
                                                          //       showAddToCartFromHomeBottomSheet(
                                                          //         context,
                                                          //         topratedproductscontroller
                                                          //             .productList[
                                                          //                 i]
                                                          //             .productImages[
                                                          //                 0]
                                                          //             .imageUrl,
                                                          //         topratedproductscontroller
                                                          //             .productList[
                                                          //                 i]
                                                          //             .name,
                                                          //         topratedproductscontroller
                                                          //             .productList[
                                                          //                 i]
                                                          //             .price,
                                                          //         topratedproductscontroller
                                                          //             .productList[
                                                          //                 i]
                                                          //             .id,
                                                          //         topratedproductscontroller
                                                          //             .productList[
                                                          //                 i]
                                                          //             .minOrderQuantity,
                                                          //         topratedproductscontroller
                                                          //             .productList[
                                                          //                 i]
                                                          //             .productRating
                                                          //             .toString(),
                                                          //       );
                                                          //     },
                                                          //     child: Container(
                                                          //       height: 15,
                                                          //       width: 30,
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
