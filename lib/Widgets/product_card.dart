import 'package:bricksnmix/Controller/HomeCategoryController.dart';
import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Screens/product_details_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductCard extends StatefulWidget {
  final int index;
  final VoidCallback toggleWishlist;

  const ProductCard({
    super.key,
    required this.index,
    required this.toggleWishlist,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  @override
  Widget build(BuildContext context) {
    String SERVER_URL = ApiConfig.baseUrl;
    HomeCategoryController homeCategoryController =
        Get.put(HomeCategoryController());
    ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());
    var screeenSize = MediaQuery.of(context).size;
    var width = screeenSize.width;
    var height = screeenSize.height;
    return Obx(
      () {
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
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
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
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: Container(
                      height: height * 0.18,
                      width: width * width,
                      decoration: BoxDecoration(
                        // color: const Color.fromARGB(255, 231, 225, 225),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Stack(
                        children: [
                          Center(
                            child: SizedBox(
                              width: width * 0.3,
                              height: height * 0.5,
                              child: homeCategoryController
                                          .productList[widget.index]
                                          .productImages
                                          .isNotEmpty &&
                                      homeCategoryController
                                              .productList[widget.index]
                                              .productImages[0]
                                              .imageUrl !=
                                          null &&
                                      homeCategoryController
                                          .productList[widget.index]
                                          .productImages[0]
                                          .imageUrl
                                          .isNotEmpty
                                  ? Image.network(
                                      '$SERVER_URL${homeCategoryController.productList[widget.index].productImages[0].imageUrl}',
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error,
                                              stackTrace) =>
                                          Image.asset(Assets.noImageAvailable),
                                    )
                                  : Image.asset(
                                      Assets.noImageAvailable,
                                    ),
                            ),
                          ),

                          // Center(
                          //   child: Image.asset(
                          //     widget.product.productImages,
                          //     fit: BoxFit.cover,
                          //     width: width * 0.3,
                          //     height: height * 0.5,
                          //   ),
                          // ),
                          // Positioned(
                          //   top: 4,
                          //   right: 4,
                          //   child: IconButton(
                          //     icon: Icon(
                          //       widget.product.isWishlisted
                          //           ? Icons.favorite
                          //           : Icons.favorite_border,
                          //       color: widget.product.isWishlisted
                          //           ? Appcolors.red
                          //           : Appcolors.grey,
                          //     ),
                          //     onPressed: widget.toggleWishlist,
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          homeCategoryController.productList[widget.index].name,
                          style: TextStyle(
                            fontSize: width * 0.04,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: height * 0.001),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              '\$${homeCategoryController.productList[widget.index].offerPercent}',
                              style: TextStyle(
                                fontSize: width * 0.04,
                                fontWeight: FontWeight.bold,
                                color: Appcolors.black,
                              ),
                            ),
                            SizedBox(width: width * 0.02),
                            Text(
                              '\$${homeCategoryController.productList[widget.index].actualPrice}',
                              style: TextStyle(
                                fontSize: width * 0.032,
                                fontWeight: FontWeight.bold,
                                color: Appcolors.grey,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: height * 0.001),
                        Text(
                          '${homeCategoryController.productList[widget.index].offerPercent} off',
                          style: TextStyle(
                            fontSize: width * 0.04,
                            fontWeight: FontWeight.bold,
                            color: Appcolors.forestGreen,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
