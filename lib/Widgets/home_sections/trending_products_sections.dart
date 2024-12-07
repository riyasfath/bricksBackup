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
    Trendingproductscontroller trendingproductscontroller =
        Get.put(Trendingproductscontroller());
    ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());
    final RatingController ratingController = Get.put(RatingController());

    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.width / 1.60,
      color: const Color(0xffEAFFC8),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                  padding:
                      EdgeInsets.all(ResponsiveInfo.isMobile(context) ? 8 : 12),
                  child: RichText(
                    maxLines: 1,
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Trending ',
                          style: TextStyle(
                              fontSize:
                                  ResponsiveInfo.isMobile(context) ? 19 : 22,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF233FA3)),
                        ),
                        TextSpan(
                          text: 'Products',
                          style: TextStyle(
                              fontSize:
                                  ResponsiveInfo.isMobile(context) ? 19 : 22,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF233FA3)),
                        ),
                      ],
                    ),
                  )),
              InkWell(
                onTap: () {
                  trendingproductscontroller.scrollToRight();
                },
                child: Padding(
                  padding:
                      EdgeInsets.all(ResponsiveInfo.isMobile(context) ? 8 : 12),
                  child: Image.asset(
                    'assets/homecategory/rightcirclearrow.png',
                    width: 30,
                    height: 27,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ],
          ),
          Obx(
            () {
              final controller = Get.find<Trendingproductscontroller>();
              if (controller.isLoading.isTrue) {
                return const SizedBox(
                  height: 200,
                  child: Center(child: CircularProgressIndicator()),
                );
              } else {
                return MediaQuery.removePadding(
                  context: context,
                  removeBottom: false,
                  removeLeft: false,
                  removeRight: false,
                  removeTop: false,
                  child: SizedBox(
                    width: double.infinity,
                    height: ResponsiveInfo.isMobile(context) ? 200 : 200,
                    child: ListView(
                      controller: trendingproductscontroller.scrollController,
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.fromLTRB(
                        ResponsiveInfo.isMobile(context) ? 2 : 5,
                        0,
                        ResponsiveInfo.isMobile(context) ? 2 : 5,
                        0,
                      ),
                      children: List.generate(
                        controller.productList.length,
                        (i) => GestureDetector(
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(
                              ResponsiveInfo.isMobile(context) ? 2 : 5,
                              0,
                              ResponsiveInfo.isMobile(context) ? 2 : 5,
                              0,
                            ),
                            child: SizedBox(
                              width:
                                  ResponsiveInfo.isMobile(context) ? 130 : 170,
                              height:
                                  ResponsiveInfo.isMobile(context) ? 165 : 195,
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
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    controller.productList[i]
                                                                .name.length >
                                                            9
                                                        ? '${controller.productList[i].name.substring(0, 7)}..'
                                                        : controller
                                                            .productList[i]
                                                            .name,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: TextStyle(
                                                      color: Appcolors.black,
                                                      fontSize: ResponsiveInfo
                                                              .isMobile(context)
                                                          ? 13
                                                          : 15,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                  RatingBar.builder(
                                                    initialRating: controller
                                                            .productList[0]
                                                            .productRating ??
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
                                                      color:
                                                          Appcolors.forestGreen,
                                                    ),
                                                    onRatingUpdate: (rating) {},
                                                  ),
                                                  Text(
                                                    '(${controller.productList[0].productReviewCount} Reviews)',
                                                    style: const TextStyle(
                                                      fontSize: 10,
                                                      color: Appcolors.textGrey,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text(
                                                        controller
                                                                    .productList[
                                                                        i]
                                                                    // ignore: unnecessary_null_comparison
                                                                    .price !=
                                                                null
                                                            ? "\$ ${double.parse(controller.productList[i].price.toStringAsFixed(1))}"
                                                            : "\$ 0",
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
                                                      InkWell(
                                                        onTap: () {
                                                          productDetailsController
                                                              .getMinimumQuantity(
                                                                  controller
                                                                      .productList[
                                                                          i]
                                                                      .id);
                                                          showAddToCartFromHomeBottomSheet(
                                                            context,
                                                            controller
                                                                .productList[i]
                                                                .productImages[
                                                                    0]
                                                                .imageUrl,
                                                            controller
                                                                .productList[i]
                                                                .name,
                                                            controller
                                                                .productList[i]
                                                                .price,
                                                            controller
                                                                .productList[i]
                                                                .id,
                                                            controller
                                                                .productList[i]
                                                                .minOrderQuantity,
                                                            controller
                                                                .productList[i]
                                                                .productRating
                                                                .toString(),
                                                          );
                                                        },
                                                        child: Container(
                                                          height: 15,
                                                          width: 35,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Appcolors
                                                                .forestGreen,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                              2,
                                                            ),
                                                          ),
                                                          child: const Center(
                                                            child: Text(
                                                              "Add",
                                                              style: TextStyle(
                                                                color: Appcolors
                                                                    .pureWhite,
                                                                fontSize: 10,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          IconButton(
                                            icon: Icon(
                                              controller.productList[i]
                                                      .isWishlisted
                                                  ? Icons.favorite
                                                  : Icons.favorite_border,
                                              color: controller.productList[i]
                                                      .isWishlisted
                                                  ? Appcolors.red
                                                  : Appcolors.black,
                                            ),
                                            onPressed: () {
                                              setState(() {
                                                if (controller.productList[i]
                                                    .isWishlisted) {
                                                  productDetailsController
                                                      .deleteFromWishlist(
                                                          controller
                                                              .productList[i]
                                                              .id);
                                                } else {
                                                  productDetailsController
                                                      .addToWishlist(controller
                                                          .productList[i].id);
                                                }
                                                controller.productList[i]
                                                        .isWishlisted =
                                                    !controller.productList[i]
                                                        .isWishlisted;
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
                                        child: Uri.tryParse(controller
                                                        .productList[i]
                                                        .productImages[0]
                                                        .imageUrl)
                                                    ?.isAbsolute ==
                                                true
                                            ? Image.network(
                                                // '$SERVER_URL${controller.productList[i].productImages[0].imageUrl}',
                                                controller.productList[i]
                                                    .productImages[0].imageUrl,
                                                fit: BoxFit.cover,
                                                errorBuilder: (context, error,
                                                        stackTrace) =>
                                                    Image.asset(Assets
                                                        .noImageAvailable),
                                              )
                                            : Image.asset(
                                                Assets.noImageAvailable,
                                              ),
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
                                              overflow: TextOverflow.ellipsis,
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
                                            RatingBar.builder(
                                              initialRating: controller
                                                      .productList[0]
                                                      .productRating ??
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
                                            Text(
                                              '(${controller.productList[0].productReviewCount} Reviews)',
                                              style: const TextStyle(
                                                fontSize: 10,
                                                color: Appcolors.textGrey,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  controller.productList[i]
                                                              .price !=
                                                          null
                                                      ? "\$ ${double.parse(controller.productList[i].price.toStringAsFixed(1))}"
                                                      : "\$ 0",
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
                                                InkWell(
                                                  onTap: () {
                                                    productDetailsController
                                                        .getMinimumQuantity(
                                                            controller
                                                                .productList[i]
                                                                .id);
                                                    showAddToCartFromHomeBottomSheet(
                                                      context,
                                                      controller
                                                          .productList[i]
                                                          .productImages[0]
                                                          .imageUrl,
                                                      controller
                                                          .productList[i].name,
                                                      controller
                                                          .productList[i].price,
                                                      controller
                                                          .productList[i].id,
                                                      controller.productList[i]
                                                          .minOrderQuantity,
                                                      controller.productList[i]
                                                          .productRating
                                                          .toString(),
                                                    );
                                                  },
                                                  child: Container(
                                                    height: 15,
                                                    width: 35,
                                                    decoration: BoxDecoration(
                                                      color:
                                                          Appcolors.forestGreen,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                        2,
                                                      ),
                                                    ),
                                                    child: const Center(
                                                      child: Text(
                                                        "Add",
                                                        style: TextStyle(
                                                          color: Appcolors
                                                              .pureWhite,
                                                          fontSize: 10,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                )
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
                          ),
                          onTap: () {
                            productDetailsController.getSingleProduct(
                              controller.productList[i].id,
                            );
                            ratingController.getReviews(
                              controller.productList[i].id,
                            );
                            productDetailsController.getSimilarProduct(
                                controller.productList[i].id);
                            trendingproductscontroller.getAllProducts();
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProductDetailsPage(
                                  prodId: controller.productList[i].id,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
