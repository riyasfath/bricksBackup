import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/SubcategoryController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingProductsController.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryProductGridSection extends StatefulWidget {
  const CategoryProductGridSection({super.key});

  @override
  State<CategoryProductGridSection> createState() =>
      _CategoryProductGridSectionState();
}

class _CategoryProductGridSectionState
    extends State<CategoryProductGridSection> {
  @override
  Widget build(BuildContext context) {
    Get.put(ProductController());
    ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());
    final RatingController ratingController = Get.put(RatingController());
    Trendingproductscontroller trendingproductscontroller =
        Get.put(Trendingproductscontroller());

    return Column(
      children: [
        GetBuilder<ProductController>(
          init: ProductController(),
          builder: (controller) {
            return Obx(
              () => controller.isLoading.isTrue
                  ? const SizedBox(
                      height: 150,
                      child: Center(child: CircularProgressIndicator()),
                    )
                  : Padding(
                      padding: EdgeInsets.fromLTRB(
                        ResponsiveInfo.isMobile(context) ? 10 : 15,
                        0,
                        ResponsiveInfo.isMobile(context) ? 10 : 15,
                        0,
                      ),
                      child: SizedBox(
                        height: ResponsiveInfo.isMobile(context) ? 350 : 350,
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            int crossAxisCount = constraints.maxWidth ~/ 200;

                            return GridView.builder(
                              scrollDirection: Axis.horizontal,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 5,
                                crossAxisSpacing: 5,
                                childAspectRatio:
                                    (constraints.maxWidth / crossAxisCount) /
                                        270,
                              ),
                              itemCount: controller.productList.length,
                              itemBuilder: (context, i) {
                                final product = controller.productList[i];
                                return GestureDetector(
                                  onTap: () {
                                    productDetailsController
                                        .getSingleProduct(product.id);
                                    ratingController.getReviews(product.id);
                                    productDetailsController
                                        .getSimilarProduct(product.id);
                                    trendingproductscontroller.getAllProducts();
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            ProductDetailsPage(
                                                prodId: product.id),
                                      ),
                                    );
                                  },
                                  child: SizedBox(
                                    width: ResponsiveInfo.isMobile(context)
                                        ? 130
                                        : 170,
                                    height: ResponsiveInfo.isMobile(context)
                                        ? 165
                                        : 195,
                                    child: Card(
                                      color: Appcolors.pureWhite,
                                      elevation:
                                          ResponsiveInfo.isMobile(context)
                                              ? 5
                                              : 10,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        side: const BorderSide(
                                            color: Appcolors.grey, width: 1),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          left: 8.0,
                                          right: 5.0,
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Container(
                                                    width:
                                                        ResponsiveInfo.isMobile(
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
                                                          const BorderRadius
                                                              .all(
                                                        Radius.circular(5),
                                                      ),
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
                                                        color: Appcolors.white,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                IconButton(
                                                  icon: Icon(
                                                    product.isWishlisted
                                                        ? Icons.favorite
                                                        : Icons.favorite_border,
                                                    color: product.isWishlisted
                                                        ? Appcolors.red
                                                        : Appcolors.black,
                                                    size: 25,
                                                  ),
                                                  onPressed: () {
                                                    setState(() {
                                                      if (product
                                                          .isWishlisted) {
                                                        productDetailsController
                                                            .deleteFromWishlist(
                                                                product.id);
                                                      } else {
                                                        productDetailsController
                                                            .addToWishlist(
                                                                product.id);
                                                      }
                                                      product.isWishlisted =
                                                          !product.isWishlisted;
                                                      productDetailsController
                                                          .productList
                                                          .refresh();
                                                    });
                                                  },
                                                ),
                                              ],
                                            ),
                                            Center(
                                              child: SizedBox(
                                                height: 65,
                                                width: 100,
                                                child: product.productImages
                                                        .isNotEmpty
                                                    ? Image.network(
                                                        product.productImages[0]
                                                            .imageUrl,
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
                                            Text(
                                              product.name.length > 15
                                                  ? "${product.name.substring(0, 10)}.."
                                                  : product.name,
                                              maxLines: 1,
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              textAlign: TextAlign.start,
                                              textScaler: TextScaler.linear(
                                                MediaQuery.of(context)
                                                    .textScaler
                                                    .scale(1.0),
                                              ),
                                            ),
                                            // RatingBar.builder(
                                            //   initialRating:
                                            //       product.productRating ?? 0.0,
                                            //   minRating: 1,
                                            //   direction: Axis.horizontal,
                                            //   allowHalfRating: true,
                                            //   itemCount: 5,
                                            //   ignoreGestures: true,
                                            //   itemSize: 14,
                                            //   itemBuilder: (context, _) =>
                                            //       const Icon(
                                            //     Icons.star,
                                            //     color: Appcolors.forestGreen,
                                            //   ),
                                            //   onRatingUpdate: (rating) {},
                                            // ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  " ₹${product.price}",
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  textScaler: TextScaler.linear(
                                                    MediaQuery.of(context)
                                                        .textScaler
                                                        .scale(1.0),
                                                  ),
                                                ),
                                                // InkWell(
                                                //   onTap: () {
                                                //     productDetailsController
                                                //         .getMinimumQuantity(
                                                //             controller
                                                //                 .productList[i].id);
                                                //     showAddToCartFromHomeBottomSheet(
                                                //       context,
                                                //       controller
                                                //           .productList[i]
                                                //           .productImages[0]
                                                //           .imageUrl,
                                                //       controller
                                                //           .productList[i].name,
                                                //       controller
                                                //           .productList[i].price,
                                                //       controller.productList[i].id,
                                                //       controller.productList[i]
                                                //           .minOrderQuantity,
                                                //       controller.productList[i]
                                                //           .productRating
                                                //           .toString(),
                                                //     );
                                                //   },
                                                //   child: Container(
                                                //     height: 15,
                                                //     width: 35,
                                                //     decoration: BoxDecoration(
                                                //       color: Appcolors.forestGreen,
                                                //       borderRadius:
                                                //           BorderRadius.circular(2),
                                                //     ),
                                                //     child: const Center(
                                                //       child: Text(
                                                //         "Add",
                                                //         style: TextStyle(
                                                //           color:
                                                //               Appcolors.pureWhite,
                                                //           fontSize: 10,
                                                //           fontWeight:
                                                //               FontWeight.bold,
                                                //         ),
                                                //       ),
                                                //     ),
                                                //   ),
                                                // ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ),
            );
          },
        ),
      ],
    );
  }
}
