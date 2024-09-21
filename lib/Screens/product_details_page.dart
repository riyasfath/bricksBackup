import 'dart:io';

import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class ProductDetailsPage extends StatelessWidget {
  final int prodId;
  const ProductDetailsPage({super.key, required this.prodId});

  @override
  Widget build(BuildContext context) {
    // const String baseUrl = 'http://195.35.20.1:8000';
    String SERVER_URL = dotenv.env['SERVER_URL']!;
    ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());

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
              return Obx(
                () => controller.isLoading.isTrue
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : Column(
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
                                        Center(
                                          child: SizedBox(
                                            height: 200,
                                            width: 200,
                                            child: controller.productList[0]
                                                            .image !=
                                                        null &&
                                                    Uri.tryParse(controller
                                                                .productList[0]
                                                                .image!)
                                                            ?.isAbsolute ==
                                                        false
                                                ? Image.network(
                                                    '$SERVER_URL${controller.productList[0].image}',
                                                    fit: BoxFit.cover,
                                                    errorBuilder: (context,
                                                            error,
                                                            stackTrace) =>
                                                        Image.asset(Assets
                                                            .noImageAvailable),
                                                  )
                                                : Image.asset(
                                                    Assets.noImageAvailable,
                                                  ),
                                          ),
                                        ),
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
                                                maxLines:
                                                    2, // Allows unlimited lines
                                                overflow: TextOverflow
                                                    .visible, // Text will wrap to the next line
                                              ),
                                            ),
                                            const Spacer(),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 4),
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
                                              padding:
                                                  const EdgeInsets.symmetric(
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
                                        const SizedBox(height: 16),
                                        // const Text(
                                        //   'Quantity',
                                        //   style: TextStyle(
                                        //     fontSize: 18,
                                        //     fontWeight: FontWeight.bold,
                                        //   ),
                                        // ),
                                        // const SizedBox(height: 8),
                                        // Container(
                                        //   height: 38,
                                        //   width: 90,
                                        //   decoration: BoxDecoration(
                                        //     color: Appcolors.darkMagenta,
                                        //     borderRadius:
                                        //         BorderRadius.circular(5),
                                        //   ),
                                        //   child: Row(
                                        //     mainAxisAlignment:
                                        //         MainAxisAlignment.spaceEvenly,
                                        //     crossAxisAlignment:
                                        //         CrossAxisAlignment.center,
                                        //     children: [
                                        //       InkWell(
                                        //         onTap: () {
                                        //           controller.decreaseCount();
                                        //         },
                                        //         child: Image.asset(
                                        //           Assets.minusSign,
                                        //           width: 15,
                                        //           height: 15,
                                        //         ),
                                        //       ),
                                        //       Padding(
                                        //         padding:
                                        //             const EdgeInsets.symmetric(
                                        //                 horizontal: 16.0),
                                        //         child: Text(
                                        //           controller.cartCount
                                        //               .toString(),
                                        //           style: const TextStyle(
                                        //             fontSize: 20,
                                        //             fontWeight: FontWeight.bold,
                                        //           ),
                                        //         ),
                                        //       ),
                                        //       InkWell(
                                        //         onTap: () {
                                        //           controller.increaseCount();
                                        //         },
                                        //         child: Image.asset(
                                        //           Assets.plusSign,
                                        //           width: 15,
                                        //           height: 15,
                                        //         ),
                                        //       ),
                                        //     ],
                                        //   ),
                                        // ),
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
                                  onPressed: () {},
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
                      ),
              );
            },
          ),
        ),
      ),
    );
  }
}
