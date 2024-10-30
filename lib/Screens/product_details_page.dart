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
                Icons.favorite,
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
                                        height: height * 0.25,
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
                                                    fit: BoxFit.cover,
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
                                          Flexible(
                                            child: Text(
                                              controller.productList[0].name,
                                              style: const TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              maxLines: 2,
                                              overflow: TextOverflow.visible,
                                            ),
                                          ),
                                          const Spacer(),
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
                                            itemBuilder: (context, _) =>
                                                const Icon(
                                              Icons.star,
                                              color: Appcolors.amber,
                                              size: 2,
                                            ),
                                            onRatingUpdate: (rating) {
                                              print(rating);
                                            },
                                          ),
                                          const SizedBox(width: 4),
                                          const Text(
                                            '(374 Reviews)',
                                            style: TextStyle(
                                              fontSize: 18,
                                              color: Appcolors.grey,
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
                                              color: Appcolors.grey,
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
                                      // const SizedBox(height: 4),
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
                                              color: Appcolors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: height * 0.02),
                                      const Text(
                                        'Description',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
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
                                        'adfdd',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const Text(
                                        'Textt',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: height * 0.02),
                                      Container(
                                        height: 30,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          border: Border.all(
                                            color: Appcolors.grey,
                                            width: 2.0,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            const Text(
                                              'Product Highlights',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 12,
                                                color: Appcolors.black,
                                              ),
                                            ),
                                            IconButton(
                                              icon: const Icon(
                                                Icons.info_outline,
                                                color: Appcolors.black,
                                                size: 15,
                                              ),
                                              onPressed: () {
                                                showModalBottomSheet(
                                                  context: context,
                                                  shape:
                                                      const RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.vertical(
                                                            top:
                                                                Radius.circular(
                                                                    16)),
                                                  ),
                                                  builder: (context) => Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            16.0),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        const Text(
                                                          'Product Information',
                                                          style: TextStyle(
                                                            fontSize: 18,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color:
                                                                Appcolors.black,
                                                          ),
                                                        ),
                                                        SizedBox(
                                                            height:
                                                                height * 0.02),
                                                        const Text(
                                                          'Here you can include legal information or detailed '
                                                          'descriptions about the product. .',
                                                          style: TextStyle(
                                                              fontSize: 14,
                                                              color: Appcolors
                                                                  .grey),
                                                        ),
                                                        SizedBox(
                                                            height:
                                                                height * 0.02),
                                                      ],
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                      const Text(
                                        'Text',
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
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {
                                  if (loginController
                                      .checkingIsLoggedIn.value) {
                                    if (cartController.isAddedToCart.isTrue) {
                                      Get.to(() => const MyCart());
                                    } else {
                                      cartController.addToCart(prodId);
                                    }
                                  } else {
                                    // Get.to(() => const Login());
                                    if (cartController.isAddedToCart.isTrue) {
                                      Get.to(() => const MyCart());
                                    } else {
                                      cartController.addHiveCartItems(
                                        prodId,
                                        controller.productList[0].name,
                                        controller.productList[0].price,
                                        controller
                                            .productList[0].minOrderQuantity, // quantity
                                        controller
                                                .productList[0]
                                                .productImages[0]
                                                .imageUrl,
                                      );
                                    }
                                  }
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
                                child: Text(
                                  cartController.isAddedToCart.isTrue
                                      ? 'Go to Cart'
                                      : 'Add to Cart',
                                  style: const TextStyle(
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
}
