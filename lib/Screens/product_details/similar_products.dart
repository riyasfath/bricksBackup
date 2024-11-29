import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/home_controller/TodaySpecialOfferController.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class SimilarProductSection extends StatefulWidget {
  const SimilarProductSection({super.key});

  @override
  State<SimilarProductSection> createState() => _SimilarProductSectionState();
}

class _SimilarProductSectionState extends State<SimilarProductSection> {
  @override
  void initState() {
    super.initState();

    // trendingproductscontroller.onInit();
  }

  @override
  Widget build(BuildContext context) {
    String SERVER_URL = ApiConfig.baseUrl;

    final TodaySpecialOfferController todaySpecialOfferController =
        Get.put(TodaySpecialOfferController());

    final ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());

    final RatingController ratingController = Get.put(RatingController());

    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.width / 1.60,
      color: const Color(0xFFF2FAFF),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding:
                    EdgeInsets.all(ResponsiveInfo.isMobile(context) ? 8 : 12),
                child: Text(
                  "Similar products",
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
                    fontWeight: FontWeight.bold,
                    color: Appcolors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
          GetBuilder<ProductDetailsController>(
            init: ProductDetailsController(),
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
                          height: ResponsiveInfo.isMobile(context) ? 200 : 220,
                          child: ListView.builder(
                            controller:
                                todaySpecialOfferController.scrollController,
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.fromLTRB(
                              ResponsiveInfo.isMobile(context) ? 10 : 15,
                              0,
                              ResponsiveInfo.isMobile(context) ? 10 : 15,
                              0,
                            ),
                            itemCount: controller.similarProductList.length,
                            itemBuilder: (context, i) {
                              final product = controller.similarProductList[i];
                              return GestureDetector(
                                onTap: () {
                                  productDetailsController
                                      .getSingleProduct(product.id);
                                  ratingController.getReviews(product.id);
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ProductDetailsPage(
                                        prodId: product.id,
                                      ),
                                    ),
                                  );
                                },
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
                                              Positioned(
                                                top: 45,
                                                left: 0,
                                                right: 0,
                                                child: Center(
                                                  child: SizedBox(
                                                    height: 100,
                                                    width: 100,
                                                    child: product.productImages
                                                                .isNotEmpty &&
                                                            product
                                                                .productImages[
                                                                    0]
                                                                .imageUrl
                                                                .isNotEmpty
                                                        ? Image.network(
                                                            '$SERVER_URL${product.productImages[0].imageUrl}',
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
                                              ),
                                              Positioned(
                                                top: 4,
                                                left: 5,
                                                right: 5,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                      width: ResponsiveInfo
                                                              .isMobile(context)
                                                          ? 30
                                                          : 50,
                                                      padding: EdgeInsets.all(
                                                        ResponsiveInfo.isMobile(
                                                                context)
                                                            ? 3
                                                            : 5,
                                                      ),
                                                      decoration: BoxDecoration(
                                                        color: Appcolors.red,
                                                        border: Border.all(
                                                            color:
                                                                Appcolors.red),
                                                        borderRadius:
                                                            const BorderRadius
                                                                .all(
                                                                Radius.circular(
                                                                    5)),
                                                      ),
                                                      child: Text(
                                                        product.offerPercent
                                                                ?.toString() ??
                                                            '0%',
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
                                                    // IconButton(
                                                    //   icon: Icon(
                                                    //     product.isWishlisted
                                                    //         ? Icons.favorite
                                                    //         : Icons
                                                    //             .favorite_border,
                                                    //     color: product
                                                    //             .isWishlisted
                                                    //         ? Appcolors.red
                                                    //         : Appcolors.black,
                                                    //   ),
                                                    //   onPressed: () {
                                                    //     setState(() {
                                                    //       if (product
                                                    //           .isWishlisted) {
                                                    //         productDetailsController
                                                    //             .deleteFromWishlist(
                                                    //                 product.id);
                                                    //         product.isWishlisted =
                                                    //             false;
                                                    //       } else {
                                                    //         productDetailsController
                                                    //             .addToWishlist(
                                                    //                 product.id);
                                                    //         product.isWishlisted =
                                                    //             true;
                                                    //       }
                                                    //       controller.productList
                                                    //           .refresh();
                                                    //     });
                                                    //   },
                                                    // ),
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
                                                const SizedBox(
                                                  height: 6,
                                                ),
                                                Text(
                                                  product.name,
                                                  maxLines: 2,
                                                  style: TextStyle(
                                                    fontSize:
                                                        ResponsiveInfo.isMobile(
                                                                context)
                                                            ? 13
                                                            : 15,
                                                    fontWeight: FontWeight.bold,
                                                    color: Appcolors.black,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                ),
                                                RatingBar.builder(
                                                  initialRating:
                                                      product.productRating ??
                                                          0.0,
                                                  minRating: 1,
                                                  direction: Axis.horizontal,
                                                  allowHalfRating: true,
                                                  itemCount: 5,
                                                  ignoreGestures: true,
                                                  itemSize: 15,
                                                  itemBuilder: (context, _) =>
                                                      const Icon(
                                                    Icons.star,
                                                    color:
                                                        Appcolors.forestGreen,
                                                  ),
                                                  onRatingUpdate: (rating) {},
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      product.price != null
                                                          ? "\$ ${product.price}"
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
                                                        color: Appcolors.black,
                                                      ),
                                                      textAlign:
                                                          TextAlign.center,
                                                    ),
                                                    Expanded(
                                                      flex: 1,
                                                      child: Icon(
                                                        Icons.add_box_rounded,
                                                        color: Colors.green,
                                                        size: ResponsiveInfo
                                                                .isMobile(
                                                                    context)
                                                            ? 18
                                                            : 23,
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
              );
            },
          ),
        ],
      ),
    );
  }
}
