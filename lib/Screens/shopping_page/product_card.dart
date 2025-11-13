import 'package:bricksnmix/Controller/HomeCategoryController.dart';
import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductCard extends StatefulWidget {
  final int index;
  const ProductCard({
    super.key,
    required this.index,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  @override
  Widget build(BuildContext context) {
    HomeCategoryController homeCategoryController =
        Get.put(HomeCategoryController());
    ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Obx(
      () {
        bool isWishlisted =
            homeCategoryController.productList[widget.index].isWishlisted;

        return GestureDetector(
          onTap: () {
            productDetailsController.getSingleProduct(
              homeCategoryController.productList[widget.index].id,
            );

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProductDetailsPage(
                  prodId: homeCategoryController.productList[widget.index].id,
                ),
              ),
            );
          },
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Appcolors.pureWhite,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Appcolors.grey,
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: height * 0.01,
                      ),
                      Center(
                        child: Container(
                          height: height * 0.15,
                          width: width * 0.50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Center(
                            child: SizedBox(
                              width: width * 0.50,
                              height: height * 0.15,
                              child: homeCategoryController
                                          .productList[widget.index]
                                          .productImages
                                          .isNotEmpty &&
                                      homeCategoryController
                                          .productList[widget.index]
                                          .productImages[0]
                                          .imageUrl
                                          .isNotEmpty
                                  ? Image.network(
                                      homeCategoryController
                                          .productList[widget.index]
                                          .productImages[0]
                                          .imageUrl,
                                      fit: BoxFit.fill,
                                      errorBuilder: (context, error,
                                              stackTrace) =>
                                          Image.asset(Assets.noImageAvailable),
                                    )
                                  : Image.asset(
                                      Assets.noImageAvailable,
                                    ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 8.0,
                          right: 8.0,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              homeCategoryController.productList[widget.index]
                                          .name.length >
                                      15
                                  ? "${homeCategoryController.productList[widget.index].name.substring(0, 15)}.."
                                  : homeCategoryController
                                      .productList[widget.index].name,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textScaler: TextScaler.linear(
                                MediaQuery.of(context).textScaler.scale(1.0),
                              ),
                            ),

                            SizedBox(height: height * 0.001),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  '₹ ${homeCategoryController.productList[widget.index].price}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Appcolors.black,
                                  ),
                                  textScaler: TextScaler.linear(
                                    MediaQuery.of(context)
                                        .textScaler
                                        .scale(1.0),
                                  ),
                                ),
                                SizedBox(width: width * 0.025),
                                Text(
                                  ' ₹ ${homeCategoryController.productList[widget.index].actualPrice}',
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: Appcolors.grey,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                  textScaler: TextScaler.linear(
                                    MediaQuery.of(context)
                                        .textScaler
                                        .scale(1.0),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: height * 0.001,
                            ),
                            // Row(
                            //   children: [
                            //     RatingBar.builder(
                            //       initialRating: homeCategoryController
                            //               .productList[widget.index]
                            //               .productRating ??
                            //           0.0,
                            //       minRating: 1,
                            //       direction: Axis.horizontal,
                            //       allowHalfRating: true,
                            //       itemCount: 5,
                            //       ignoreGestures: true,
                            //       itemSize: 14,
                            //       itemBuilder: (context, _) => const Icon(
                            //         Icons.star,
                            //         color: Appcolors.forestGreen,
                            //       ),
                            //       onRatingUpdate: (rating) {},
                            //     ),
                            //     SizedBox(
                            //       width: width * 0.01,
                            //     ),
                            //     Text(
                            //       '(${homeCategoryController.productList[widget.index].productReviewCount} Reviews)',
                            //       style: const TextStyle(
                            //         fontSize: 10,
                            //         color: Appcolors.textGrey,
                            //         fontWeight: FontWeight.bold,
                            //       ),
                            //     ),
                            //   ],
                            // ),
                            Text(
                              '${homeCategoryController.productList[widget.index].offerPercent} off',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Appcolors.forestGreen,
                              ),
                              textScaler: TextScaler.linear(
                                MediaQuery.of(context).textScaler.scale(1.0),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Wishlist in the category

              Positioned(
                top: -7,
                right: -7,
                child: IconButton(
                  icon: Icon(
                    isWishlisted ? Icons.favorite : Icons.favorite_border,
                    color: isWishlisted ? Appcolors.red : Appcolors.black,
                  ),
                  onPressed: () {
                    setState(() {
                      if (isWishlisted) {
                        productDetailsController.deleteFromWishlist(
                          homeCategoryController.productList[widget.index].id,
                        );
                        homeCategoryController
                            .productList[widget.index].isWishlisted = false;
                      } else {
                        productDetailsController.addToWishlist(
                          homeCategoryController.productList[widget.index].id,
                        );
                        homeCategoryController
                            .productList[widget.index].isWishlisted = true;
                      }
                      homeCategoryController.productList.refresh();
                    });
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
