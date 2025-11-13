import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/home_controller/OfferProductController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingProductsController.dart';
import 'package:bricksnmix/Screens/cart/add_to_cart_bottom_sheet.dart';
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
  double commonPadding = 8.0;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    String SERVER_URL = ApiConfig.baseUrl;

    final OfferProductController todaySpecialOfferController =
        Get.put(OfferProductController());

    final ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());

    final RatingController ratingController = Get.put(RatingController());
    Trendingproductscontroller trendingproductscontroller =
        Get.put(Trendingproductscontroller());

    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.width / 1.50,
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
                          height: ResponsiveInfo.isMobile(context) ? 200 : 200,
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
                                  productDetailsController
                                      .getSimilarProduct(product.id);
                                  trendingproductscontroller.getAllProducts();
                                  Get.to(
                                    () =>
                                        ProductDetailsPage(prodId: product.id),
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
                                    elevation: ResponsiveInfo.isMobile(context)
                                        ? 5
                                        : 10,
                                    shape: RoundedRectangleBorder(
                                      side: const BorderSide(
                                        color: Appcolors.grey,
                                        width: 1,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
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
                                              ),
                                              Padding(
                                                // padding:
                                                //     const EdgeInsets.all(10),
                                                // the wishlist icon commented time added this padding . if you uncomment the the wishlist remove this
                                                padding: EdgeInsets.fromLTRB(
                                                    // this is already wishlist existing time given padding
                                                    commonPadding,
                                                    0,
                                                    0,
                                                    0),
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
                                                                  .isWishlisted;
                                                          productDetailsController
                                                              .productList
                                                              .refresh();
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
                                                commonPadding, 0, 0, 0),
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
                                                  // product.name,
                                                  product.name.length > 15
                                                      ? '${product.name.substring(0, 10)}..'
                                                      : product.name,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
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
                                                // RATING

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
                                                      MainAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      " ₹${product.price}",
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
                                                    const SizedBox(
                                                      width: 10,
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
                                                              .productImages[0]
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
              );
            },
          ),
        ],
      ),
    );
  }
}
