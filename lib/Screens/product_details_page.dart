import 'dart:io';

import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/LoginController.dart';
import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/ProfileController.dart';
import 'package:bricksnmix/Screens/login.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ProductDetailsPage extends StatelessWidget {
  final int prodId;
  const ProductDetailsPage({super.key, required this.prodId});

  @override
  Widget build(BuildContext context) {
    // const String baseUrl = 'http://195.35.20.1:8000';
    String SERVER_URL = dotenv.env['SERVER_URL']!;
    ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());
    ProfileController profileController = Get.put(ProfileController());
    CartController cartController = Get.put(CartController());
    LoginController loginController = Get.put(LoginController());
    PageController _pageController = PageController();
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
                productDetailsController.changeStatus();
              },
            );
          })
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await productDetailsController.getSingleProduct(prodId);
        },
        // color: Appcolors.forestGreen,
        child: Padding(
          padding: const EdgeInsets.only(
            // top: 15,
            left: 15,
            right: 15,
            bottom: 30,
          ),
          child: GetBuilder(
            init: ProductDetailsController(),
            builder: (controller) {
              return Obx(() {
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
                  ));
                } else {
                  return Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              SingleChildScrollView(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      height: 200,
                                      child: PageView.builder(
                                        controller: _pageController,
                                        itemCount: controller.productList[0]
                                            .productImages.length,
                                        itemBuilder: (context, index) {
                                          String imageUrl = controller
                                              .productList[0]
                                              .productImages[0]
                                              .imageUrl;
                                          return imageUrl != null &&
                                                  Uri.tryParse(imageUrl)
                                                          ?.isAbsolute ==
                                                      true
                                              ? Image.network(
                                                  '$SERVER_URL$imageUrl',
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (context, error,
                                                          stackTrace) =>
                                                      Image.asset(Assets
                                                          .noImageAvailable),
                                                )
                                              : Image.asset(
                                                  Assets.noImageAvailable);
                                        },
                                      ),
                                    ),
                                    SizedBox(
                                      height: 15,
                                    ),
                                    Center(
                                      child: SmoothPageIndicator(
                                        controller: _pageController,
                                        count: controller.productList[0]
                                            .productImages.length,
                                        effect: const ExpandingDotsEffect(
                                          dotHeight: 8,
                                          dotWidth: 5,
                                          activeDotColor: Appcolors.forestGreen,
                                          dotColor: Appcolors.grey,
                                        ),
                                      ),
                                    ),
                                    // First Time single images show in this Page code
                                    // Center(
                                    // child: SizedBox(
                                    //   height: 200,
                                    //   width: 200,
                                    //   child: controller
                                    //                   .productList[0]
                                    //                   .productImages[0]
                                    //                   .imageUrl !=
                                    //               null &&
                                    //           Uri.tryParse(controller
                                    //                       .productList[0]
                                    //                       .productImages[0]
                                    //                       .imageUrl!)
                                    //                   ?.isAbsolute ==
                                    //               false
                                    //       ? Image.network(
                                    //           '$SERVER_URL${controller.productList[0].productImages[0].imageUrl}',
                                    //           fit: BoxFit.cover,
                                    //           errorBuilder: (context, error,
                                    //                   stackTrace) =>
                                    //               Image.asset(Assets
                                    //                   .noImageAvailable),
                                    //         )
                                    //       : Image.asset(
                                    //           Assets.noImageAvailable,
                                    //         ),
                                    // ),
                                    // ),
                                    const SizedBox(height: 16),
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
                                        // const Spacer(),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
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
                                    const SizedBox(height: 4),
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
                                            "${controller.productList[0].offerPercent}\ %",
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
                                    const SizedBox(height: 16),
                                    const Text(
                                      'Description',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Appcolors.pastelOrange,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Text(
                                        'Lorem ipsum dolor sit amet consectetur. Eu condimentum quisque sit posuere placerat ullamcorper at venenatis.',
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Appcolors.black,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 16),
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
                                    const SizedBox(height: 16),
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
                                if (loginController.checkingIsLoggedIn.value) {
                                  cartController.addToCart(prodId);
                                } else {
                                  Get.to(() => const Login());
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                side: const BorderSide(
                                  color: Appcolors.forestGreen,
                                  width: 2,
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
                          const SizedBox(width: 16),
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
              });
            },
          ),
        ),
      ),
    );
  }
}
