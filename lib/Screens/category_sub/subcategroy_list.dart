import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/home_controller/TodaySpecialOfferController.dart';
import 'package:bricksnmix/Screens/cart/add_to_cart_bottom_sheet.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductGridSection extends StatefulWidget {
  const ProductGridSection({super.key});

  @override
  State<ProductGridSection> createState() => _ProductGridSectionState();
}

class _ProductGridSectionState extends State<ProductGridSection> {
  @override
  Widget build(BuildContext context) {
    TodaySpecialOfferController todaySpecialOfferController =
        Get.put(TodaySpecialOfferController());

    ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());

    final RatingController ratingController = Get.put(RatingController());

    return Container(
      child: Column(
        children: [
          GetBuilder<TodaySpecialOfferController>(
            init: TodaySpecialOfferController(),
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
                          height: ResponsiveInfo.isMobile(context) ? 450 : 550,
                          child: Expanded(
                            child: GridView.builder(
                              controller:
                                  todaySpecialOfferController.scrollController,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                childAspectRatio: 0.75,
                              ),
                              padding: EdgeInsets.fromLTRB(
                                ResponsiveInfo.isMobile(context) ? 10 : 15,
                                0,
                                ResponsiveInfo.isMobile(context) ? 10 : 15,
                                0,
                              ),
                              itemCount: controller.productList.length,
                              itemBuilder: (context, i) {
                                final product = controller.productList[i];
                                return GestureDetector(
                                  onTap: () {
                                    productDetailsController
                                        .getSingleProduct(product.id);
                                    ratingController.getReviews(product.id);
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            ProductDetailsPage(
                                          prodId: product.id,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Card(
                                    color: Appcolors.pureWhite,
                                    elevation: ResponsiveInfo.isMobile(context)
                                        ? 5
                                        : 10,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      side: const BorderSide(
                                        color: Appcolors.grey,
                                        width: 1,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            flex: 2,
                                            child: Stack(
                                              children: [
                                                Center(
                                                  child: SizedBox(
                                                    height: 80,
                                                    width: 90,
                                                    child: product.productImages
                                                                .isNotEmpty &&
                                                            product
                                                                .productImages[
                                                                    0]
                                                                .imageUrl
                                                                .isNotEmpty
                                                        ? Image.network(
                                                            product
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
                                                        : Image.asset(Assets
                                                            .noImageAvailable),
                                                  ),
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Padding(
                                                      padding: EdgeInsets.all(
                                                          ResponsiveInfo
                                                                  .isMobile(
                                                                      context)
                                                              ? 5
                                                              : 8),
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
                                                                : 5),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Appcolors.red,
                                                          border: Border.all(
                                                              color: Appcolors
                                                                  .red),
                                                          borderRadius:
                                                              const BorderRadius
                                                                  .all(Radius
                                                                      .circular(
                                                                          5)),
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
                                                            color: Colors.white,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    IconButton(
                                                      icon: Icon(
                                                        product.isWishlisted
                                                            ? Icons.favorite
                                                            : Icons
                                                                .favorite_border,
                                                        color: product
                                                                .isWishlisted
                                                            ? Appcolors.red
                                                            : Appcolors.black,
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
                                                              !product
                                                                  .isWishlisted; // Toggle the state locally
                                                          productDetailsController
                                                              .productList
                                                              .refresh(); // Refresh list to reflect changes
                                                        });
                                                        print(
                                                            'Icon color: ${product.isWishlisted ? "Red" : "Black"}');
                                                        print(
                                                            'Wishlist status: ${product.isWishlisted}');
                                                      },
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Padding(
                                              padding: EdgeInsets.fromLTRB(
                                                ResponsiveInfo.isMobile(context)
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
                                                  Expanded(
                                                    child: Text(
                                                      product.name,
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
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
                                                  ),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text(
                                                        product.price != null
                                                            ? "\$ ${product.price}"
                                                            : "0",
                                                        maxLines: 1,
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
                                                      ),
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
                                );
                              },
                            ),
                          ),
                        ),
                      ),
              );
            },
          ),
        ],
      ),
    );
  }
}
