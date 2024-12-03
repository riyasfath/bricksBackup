import 'dart:io';
import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingProductsController.dart';
import 'package:bricksnmix/Screens/cart/add_to_cart_bottom_sheet.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TrendingProductsSections extends StatelessWidget {
  const TrendingProductsSections({super.key});

  @override
  Widget build(BuildContext context) {
    String SERVER_URL = ApiConfig.baseUrl;

    Trendingproductscontroller trendingproductscontroller =
        Get.put(Trendingproductscontroller());
    ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());
    final RatingController ratingController = Get.put(RatingController());

    return Container(
      width: double.infinity,
      color: const Color(0xffEAFFC8),
      child: Column(
        children: [
          const SizedBox(
            height: 3,
          ),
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
                            color: const Color.fromARGB(
                              255,
                              14,
                              101,
                              17,
                            ), // Set this to green
                          ),
                        ),
                        TextSpan(
                          text: 'Products', // "Products" will be blue
                          style: TextStyle(
                            fontSize:
                                ResponsiveInfo.isMobile(context) ? 19 : 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.green, // Set this to blue
                          ),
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
                    height: 30,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ],
          ),
          GetBuilder(
            init: Trendingproductscontroller(),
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
                          height: ResponsiveInfo.isMobile(context) ? 165 : 165,
                          child: ListView(
                            controller:
                                trendingproductscontroller.scrollController,
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.fromLTRB(
                              ResponsiveInfo.isMobile(context) ? 10 : 15,
                              0,
                              ResponsiveInfo.isMobile(context) ? 10 : 15,
                              0,
                            ),
                            children: List.generate(
                              controller.productList.length,
                              (i) => GestureDetector(
                                child: Padding(
                                  padding: EdgeInsets.fromLTRB(
                                    ResponsiveInfo.isMobile(context) ? 5 : 10,
                                    0,
                                    ResponsiveInfo.isMobile(context) ? 5 : 10,
                                    0,
                                  ),
                                  child: SizedBox(
                                    width: ResponsiveInfo.isMobile(context)
                                        ? 140
                                        : 173,
                                    height: ResponsiveInfo.isMobile(context)
                                        ? 165
                                        : 195,
                                    child: Card(
                                      color: Colors.white,
                                      elevation:
                                          ResponsiveInfo.isMobile(context)
                                              ? 5
                                              : 10,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Expanded(
                                              flex: 2,
                                              child: Stack(
                                                children: [
                                                  Center(
                                                    child: SizedBox(
                                                      height: 90,
                                                      width: 90,
                                                      child: Uri.tryParse(controller
                                                                      .productList[
                                                                          i]
                                                                      .productImages[
                                                                          0]
                                                                      .imageUrl)
                                                                  ?.isAbsolute ==
                                                              true
                                                          ? Image.network(
                                                              // '$SERVER_URL${controller.productList[i].productImages[0].imageUrl}',
                                                              controller
                                                                  .productList[
                                                                      i]
                                                                  .productImages[
                                                                      0]
                                                                  .imageUrl,
                                                              fit: BoxFit.cover,
                                                              errorBuilder: (context,
                                                                      error,
                                                                      stackTrace) =>
                                                                  Image.asset(Assets
                                                                      .noImageAvailable),
                                                            )
                                                          : Image.asset(
                                                              Assets
                                                                  .noImageAvailable,
                                                            ),
                                                    ),
                                                  ),
                                                  Align(
                                                    alignment: FractionalOffset
                                                        .topRight,
                                                    child: Padding(
                                                      padding: EdgeInsets.all(
                                                        ResponsiveInfo.isMobile(
                                                                context)
                                                            ? 5
                                                            : 8,
                                                      ),
                                                      child: Container(
                                                        width: ResponsiveInfo
                                                                .isMobile(
                                                                    context)
                                                            ? 40
                                                            : 50,
                                                        padding: EdgeInsets.all(
                                                          ResponsiveInfo
                                                                  .isMobile(
                                                                      context)
                                                              ? 3
                                                              : 5,
                                                        ),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.red,
                                                          border: Border.all(
                                                            color: Colors.red,
                                                          ),
                                                          borderRadius:
                                                              const BorderRadius
                                                                  .all(
                                                            Radius.circular(5),
                                                          ),
                                                        ),
                                                        child: Text(
                                                          controller
                                                                      .productList[
                                                                          i]
                                                                      .offerPercent !=
                                                                  null
                                                              ? controller
                                                                  .productList[
                                                                      i]
                                                                  .offerPercent
                                                                  .toString()
                                                              : '0',
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: TextStyle(
                                                            fontSize: ResponsiveInfo
                                                                    .isMobile(
                                                                        context)
                                                                ? 10
                                                                : 12,
                                                            color: Appcolors
                                                                .pureWhite,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Expanded(
                                              child: Padding(
                                                padding: EdgeInsets.fromLTRB(
                                                  ResponsiveInfo.isMobile(
                                                          context)
                                                      ? 5
                                                      : 8,
                                                  0,
                                                  0,
                                                  0,
                                                ),
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      controller
                                                          .productList[i].name,
                                                      maxLines: 2,
                                                      style: TextStyle(
                                                        color: Appcolors.black,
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
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          controller.productList[i]
                                                                      .price !=
                                                                  null
                                                              ? "\$ ${controller.productList[i].price}"
                                                              : "0",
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
                                                                  .productList[
                                                                      i]
                                                                  .productImages[
                                                                      0]
                                                                  .imageUrl,
                                                              controller
                                                                  .productList[
                                                                      i]
                                                                  .name,
                                                              controller
                                                                  .productList[
                                                                      i]
                                                                  .price,
                                                              controller
                                                                  .productList[
                                                                      i]
                                                                  .id,
                                                              controller
                                                                  .productList[
                                                                      i]
                                                                  .minOrderQuantity,
                                                              controller
                                                                  .productList[
                                                                      i]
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
                                                                style:
                                                                    TextStyle(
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
                                          ],
                                        ),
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
                      ),
              );
            },
          )
        ],
      ),
    );
  }
}
