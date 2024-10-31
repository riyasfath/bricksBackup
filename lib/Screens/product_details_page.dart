import 'dart:io';

import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/LoginController.dart';
import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Screens/auth/login.dart';
import 'package:bricksnmix/Screens/cart/user_cart.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ProductDetailsPage extends StatelessWidget {
  final int prodId;
  const ProductDetailsPage({super.key, required this.prodId});

  @override
  Widget build(BuildContext context) {
    String SERVER_URL = ApiConfig.baseUrl;
    ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());
    CartController cartController = Get.put(CartController());
    LoginController loginController = Get.put(LoginController());
    PageController pageController = PageController();

    cartController.addedToCartChange();

    var screeenSize = MediaQuery.of(context).size;
    var width = screeenSize.width;
    var height = screeenSize.height;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          Obx(() {
            return IconButton(
              icon: Icon(
                Icons.favorite_border,
                color: productDetailsController.isFavourite.isTrue
                    ? Appcolors.red
                    : Appcolors.black,
              ),
              onPressed: () {
                productDetailsController.addToWishlist(prodId);
              },
            );
          })
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await productDetailsController.getSingleProduct(prodId);
        },
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05, // Responsive padding
            vertical: height * 0.03,
          ),
          child: GetBuilder(
            init: ProductDetailsController(),
            builder: (controller) {
              return Obx(
                () {
                  if (controller.isLoading.isTrue) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (controller.productList.isEmpty) {
                    return const Center(
                      child: Text(
                        "Product Not Found",
                        style: TextStyle(
                          color: Appcolors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  } else {
                    return Column(
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                SingleChildScrollView(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: height * 0.35,
                                        child: PageView.builder(
                                          controller: pageController,
                                          itemCount: controller.productList[0]
                                              .productImages.length,
                                          itemBuilder: (context, index) {
                                            String imageUrl = controller
                                                .productList[0]
                                                .productImages[index]
                                                .imageUrl;

                                            return imageUrl.isNotEmpty
                                                ? Image.network(
                                                    '$SERVER_URL$imageUrl',

                                                    fit: BoxFit.fitHeight,
                                                    // fit: BoxFit.cover,
                                                    errorBuilder: (context,
                                                            error,
                                                            stackTrace) =>
                                                        Image.asset(Assets
                                                            .noImageAvailable),
                                                  )
                                                : Image.asset(
                                                    Assets.noImageAvailable);
                                          },
                                        ),
                                      ),
                                      SizedBox(height: height * 0.02),
                                      Center(
                                        child: SmoothPageIndicator(
                                          controller: pageController,
                                          count: controller.productList[0]
                                              .productImages.length,
                                          effect: const ExpandingDotsEffect(
                                            dotHeight: 8,
                                            dotWidth: 5,
                                            activeDotColor:
                                                Appcolors.forestGreen,
                                            dotColor: Appcolors.grey,
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: height * 0.02),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              controller.productList[0].name,
                                              style: const TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              maxLines: 2,
                                              overflow: TextOverflow.visible,
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: Appcolors.forestGreen,
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),
                                            child: const Text(
                                              'Most sold',
                                              style: TextStyle(
                                                  color: Appcolors.pureWhite),
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: height * 0.001),
                                      Row(
                                        children: [
                                          RatingBar.builder(
                                            initialRating: controller
                                                    .productList[0]
                                                    .productRating
                                                    .isNotEmpty
                                                ? double.parse(
                                                    controller.productList[0]
                                                        .productRating,
                                                  )
                                                : 0.0,
                                            minRating: 1,
                                            direction: Axis.horizontal,
                                            allowHalfRating: true,
                                            itemCount: 5,
                                            ignoreGestures: true,
                                            itemSize: 20,
                                            itemBuilder: (context, _) =>
                                                const Icon(
                                              Icons.star,
                                              color: Appcolors.amber,
                                              //size: 2,
                                            ),
                                            onRatingUpdate: (rating) {
                                              print(rating);
                                            },
                                          ),
                                          const SizedBox(width: 4),
                                          const Text(
                                            '(374 Reviews)',
                                            style: TextStyle(
                                              fontSize: 16,
                                              color: Appcolors.textGrey,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: height * 0.01),
                                      Row(
                                        children: [
                                          Text(
                                            "\$${controller.productList[0].actualPrice.toString()}",
                                            style: const TextStyle(
                                              fontSize: 18,
                                              color: Appcolors.textGrey,
                                              fontWeight: FontWeight.bold,
                                              decoration:
                                                  TextDecoration.lineThrough,
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            '\$${controller.productList[0].price.toString()}',
                                            style: const TextStyle(
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold,
                                              color: Appcolors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: height * 0.01),
                                      Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Appcolors.red,
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),
                                            child: Text(
                                              "${controller.productList[0].offerPercent} %",
                                              style: const TextStyle(
                                                color: Appcolors.pureWhite,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          const Text(
                                            'Delivery in 2-3 Days',
                                            style: TextStyle(
                                              fontSize: 16,
                                              color: Appcolors.textGrey,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: height * 0.01),
                                      const Text(
                                        'Description',
                                        style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Appcolors.black),
                                      ),
                                      SizedBox(height: height * 0.01),
                                      Container(
                                        padding: EdgeInsets.all(width * 0.02),
                                        decoration: BoxDecoration(
                                          color: Appcolors.pastelOrange,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: const Text(
                                          'Lorem ipsum dolor sit amet consectetur. Eu condimentum quisque sit posuere placerat ullamcorper at venenatis.',
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: Appcolors.black,
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: height * 0.02),
                                      const Text(
                                        'Reviews (374)',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const Text(
                                        'Text..............',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const Text(
                                        'Text..............',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const Text(
                                        'Text...............',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.orange.shade100,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              height: 30.0,
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 15.0, vertical: 0.01),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.local_shipping,
                                        color: Colors.orange,
                                      ),
                                      const SizedBox(width: 8.0),
                                      RichText(
                                        text: const TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'Order now for ',
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 14.0,
                                              ),
                                            ),
                                            TextSpan(
                                              text: '50% off shipping!',
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14.0,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.info_outline,
                                      color: Appcolors.black,
                                      size: 20,
                                    ),
                                    onPressed: () {
                                      showModalBottomSheet(
                                        context: context,
                                        isScrollControlled: true,
                                        shape: const RoundedRectangleBorder(
                                          borderRadius: BorderRadius.vertical(
                                              top: Radius.circular(16)),
                                        ),
                                        builder: (context) => Padding(
                                          padding: const EdgeInsets.all(16.0),
                                          child: SingleChildScrollView(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    const Text(
                                                      'FREE shipping',
                                                      style: TextStyle(
                                                        fontSize: 18,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.black,
                                                      ),
                                                    ),
                                                    IconButton(
                                                      onPressed: () {
                                                        Navigator.of(context)
                                                            .pop();
                                                      },
                                                      icon: const Icon(
                                                          Icons.close,
                                                          color:
                                                              Appcolors.black),
                                                    ),
                                                  ],
                                                ),
                                                const Text(
                                                  'On orders shipped via Alibaba.com Logistics',
                                                  style: TextStyle(
                                                      fontSize: 14,
                                                      color: Appcolors.black),
                                                ),
                                                SizedBox(height: 16.0),
                                                const Row(
                                                  children: [
                                                    Icon(Icons.local_offer,
                                                        color: Colors.black),
                                                    SizedBox(width: 8),
                                                    Expanded(
                                                      child: Text(
                                                        'Exclusive for first order',
                                                        style: TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(height: 16.0),
                                                const Text(
                                                  'A special offer for first-time Alibaba.com buyers',
                                                  style: TextStyle(
                                                      fontSize: 14,
                                                      color: Appcolors.black),
                                                ),
                                                SizedBox(height: 16.0),
                                                const Row(
                                                  children: [
                                                    Icon(Icons.rule,
                                                        color: Colors.black),
                                                    SizedBox(width: 8),
                                                    Text(
                                                      'Detailed rules',
                                                      style: TextStyle(
                                                          fontSize: 16,
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(height: 16.0),
                                                const Text(
                                                  '• First order savings: Save up to US\$20 on shipping fees on orders shipped via Alibaba.com Logistics, exclusive for your first order. If your total shipping cost equals to or is less than the discount amount, then your order ships free.',
                                                  style: TextStyle(
                                                      fontSize: 14,
                                                      color: Appcolors.black),
                                                ),
                                                SizedBox(height: 16.0),
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: height * 0.001),
                            Row(
                              children: [
                                // Expanded(
                                //   child: OutlinedButton(
                                //     onPressed: () {
                                //       if (loginController
                                //           .checkingIsLoggedIn.value) {
                                //         if (cartController
                                //             .isAddedToCart.isTrue) {
                                //           Get.to(() => const MyCart());
                                //         } else {
                                //           cartController.addToCart(prodId);
                                //         }
                                //       } else {
                                //         Get.to(() => const Login());
                                //       }
                                //     },
                                //     style: ElevatedButton.styleFrom(
                                //       side: BorderSide(
                                //         color: Appcolors.forestGreen,
                                //         width: width * 0.005,
                                //       ),
                                //       shape: RoundedRectangleBorder(
                                //         borderRadius: BorderRadius.circular(10),
                                //       ),
                                //     ),
                                //     child: Text(
                                //       cartController.isAddedToCart.isTrue
                                //           ? 'Go to Cart'
                                //           : 'Add to Cart',
                                //       style: const TextStyle(
                                //         color: Appcolors.forestGreen,
                                //         fontSize: 18,
                                //       ),
                                //     ),
                                //   ),
                                // ),
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () {
                                      showQuantityBottomSheet();
                                    },
                                    style: ElevatedButton.styleFrom(
                                      side: BorderSide(
                                        color: Appcolors.forestGreen,
                                        width: width * 0.005,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    child: const Text(
                                      'Add to Cart',
                                      style: TextStyle(
                                        color: Appcolors.forestGreen,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),
                                ),

                                SizedBox(width: width * 0.04),
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Appcolors.forestGreen,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    child: const Text(
                                      'Buy Now',
                                      style: TextStyle(
                                        color: Appcolors.pureWhite,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    );
                  }
                },
              );
            },
          ),
        ),
      ),
    );
  }

  void showQuantityBottomSheet() {
    CartController cartController = Get.put(CartController());
    LoginController loginController = Get.put(LoginController());
    Get.bottomSheet(
      Builder(
        builder: (context) {
          var screenSize = MediaQuery.of(context).size;
          var width = screenSize.width;
          var height = screenSize.height;

          return Container(
            padding: EdgeInsets.all(width * 0.04), // Adjusted padding
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Select Quantity",
                      style: TextStyle(
                        fontSize: width * 0.04, // Adjusted font size
                        fontWeight: FontWeight.bold,
                        color: Appcolors.black,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Icon(
                        Icons.close,
                        color: Appcolors.grey,
                        size: width * 0.06,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.02),
                Wrap(
                  spacing: width * 0.04,
                  runSpacing: height * 0.01,
                  children: [10, 20, 30, 40, 50].map((qty) {
                    return Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.04,
                        vertical: height * 0.015,
                      ),
                      decoration: BoxDecoration(
                        color: Appcolors.forestGreen.withOpacity(0.1),
                        border: Border.all(color: Appcolors.forestGreen),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '$qty',
                        style: TextStyle(
                          fontSize: width * 0.045,
                          color: Appcolors.forestGreen,
                        ),
                      ),
                    );
                  }).toList(),
                ),
                SizedBox(height: height * 0.02),
                Text(
                  'Quantity is less than the minimum quantity. Delivery charge applied.',
                  style: TextStyle(
                    fontSize: width * 0.03, // Adjusted font size
                    color: Colors.red,
                  ),
                ),
                SizedBox(height: height * 0.02),
                // ElevatedButton(
                //   onPressed: () {},
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor: Appcolors.pureWhite,
                //     side: BorderSide(
                //       color: Appcolors.forestGreen,
                //       width: width * 0.005,
                //     ),
                //     shape: RoundedRectangleBorder(
                //       borderRadius: BorderRadius.circular(10),
                //     ),
                //   ),
                //   child: const Text(
                //     'Add to Cart',
                //     style: TextStyle(
                //       color: Appcolors.forestGreen,
                //       fontSize: 18,
                //     ),
                //   ),
                // ),
                ElevatedButton(
                  onPressed: () {
                    if (loginController.checkingIsLoggedIn.value) {
                      if (cartController.isAddedToCart.isTrue) {
                        Get.to(() => const MyCart());
                      } else {
                        cartController.addToCart(prodId);
                      }
                    } else {
                      Get.to(() => const Login());
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Appcolors.pureWhite,
                    side: BorderSide(
                      color: Appcolors.forestGreen,
                      width: width * 0.005,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Add to Cart',
                    style: TextStyle(
                      color: Appcolors.forestGreen,
                      fontSize: 18,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
