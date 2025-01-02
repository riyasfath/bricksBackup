import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/home_controller/OfferProductController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingProductsController.dart';
import 'package:bricksnmix/Screens/cart/add_to_cart_bottom_sheet.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/Widgets/home_sections/offer_page/offer_banner.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class OfferProductSection extends StatefulWidget {
  const OfferProductSection({super.key});

  @override
  State<OfferProductSection> createState() => _OfferProductSectionState();
}

class _OfferProductSectionState extends State<OfferProductSection> {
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
      color: Appcolors.forestGreenDisableColor,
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
                  "Offer Products",
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
                    fontWeight: FontWeight.bold,
                    color: Appcolors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              Transform.translate(
                offset: const Offset(-10, 10),
                child: InkWell(
                  onTap: () {
                    Get.to(() => const OfferBannerPage());
                  },
                  child: const Text(
                    "View all",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Appcolors.grey,
                    ),
                  ),
                ),
              ),
            ],
          ),
          GetBuilder<OfferProductController>(
            init: OfferProductController(),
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
                            itemCount: controller.productList[0].product.length,
                            itemBuilder: (context, i) {
                              final product = controller.productList[0];

                              return GestureDetector(
                                onTap: () {
                                  productDetailsController
                                      .getSingleProduct(product.product[i].id);
                                  ratingController
                                      .getReviews(product.product[i].id);
                                  productDetailsController
                                      .getSimilarProduct(product.product[i].id);
                                  trendingproductscontroller.getAllProducts();
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ProductDetailsPage(
                                        prodId: product.product[i].id,
                                      ),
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
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 8.0,
                                            right: 5.0,
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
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
                                                        const BorderRadius.all(
                                                            Radius.circular(5)),
                                                  ),
                                                  child: Text(
                                                    product.product[i]
                                                            .offerPercent
                                                            ?.toString() ??
                                                        '0',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontSize: ResponsiveInfo
                                                              .isMobile(context)
                                                          ? 7
                                                          : 10,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              IconButton(
                                                icon: Icon(
                                                  product.product[i]
                                                          .isWishlisted
                                                      ? Icons.favorite
                                                      : Icons.favorite_border,
                                                  color: product.product[i]
                                                          .isWishlisted
                                                      ? Appcolors.red
                                                      : Appcolors.black,
                                                ),
                                                onPressed: () {
                                                  setState(() {
                                                    if (product.product[i]
                                                        .isWishlisted) {
                                                      productDetailsController
                                                          .deleteFromWishlist(
                                                              product.product[i]
                                                                  .id);
                                                    } else {
                                                      productDetailsController
                                                          .addToWishlist(product
                                                              .product[i].id);
                                                    }
                                                    product.product[i]
                                                            .isWishlisted =
                                                        !product.product[i]
                                                            .isWishlisted;
                                                    productDetailsController
                                                        .productList
                                                        .refresh();
                                                  });
                                                },
                                              ),
                                            ],
                                          ),
                                        ),
                                        Center(
                                          child: SizedBox(
                                            height: 70,
                                            width: 90,
                                            child: product
                                                        .product[0]
                                                        .productImages
                                                        .isNotEmpty &&
                                                    product
                                                        .product[0]
                                                        .productImages[0]
                                                        .imageUrl
                                                        .isNotEmpty
                                                ? Image.network(
                                                    '$SERVER_URL${product.product[0].productImages[0].imageUrl}',
                                                    height: 100,
                                                    width: 100,
                                                    fit: BoxFit.cover,
                                                    errorBuilder: (context,
                                                            error,
                                                            stackTrace) =>
                                                        Image.asset(
                                                      Assets.noImageAvailable,
                                                      height: 100,
                                                      width: 100,
                                                      fit: BoxFit.fill,
                                                    ),
                                                  )
                                                : Image.asset(
                                                    Assets.noImageAvailable),
                                          ),
                                        ),
                                        Expanded(
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                              left: 18,
                                              right: 12,
                                            ),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  product.product[i].name
                                                              .length >
                                                          9
                                                      ? '${product.product[i].name.substring(0, 7)}..'
                                                      : product.product[i].name,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                    color: Appcolors.black,
                                                    fontSize:
                                                        ResponsiveInfo.isMobile(
                                                                context)
                                                            ? 13
                                                            : 15,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                ),
                                                RatingBar.builder(
                                                  initialRating: product
                                                          .product[i]
                                                          .productRating ??
                                                      0.0,
                                                  minRating: 1,
                                                  direction: Axis.horizontal,
                                                  allowHalfRating: true,
                                                  itemCount: 5,
                                                  ignoreGestures: true,
                                                  itemSize: 14,
                                                  itemBuilder: (context, _) =>
                                                      const Icon(
                                                    Icons.star,
                                                    color:
                                                        Appcolors.forestGreen,
                                                  ),
                                                  onRatingUpdate: (rating) {},
                                                ),
                                                Text(
                                                  '(${product.product[i].productReviewCount} Reviews)',
                                                  style: const TextStyle(
                                                    fontSize: 10,
                                                    color: Appcolors.textGrey,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      product.product[i]
                                                                  .price !=
                                                              null
                                                          ? "\$ ${double.parse(product.product[i].price.toStringAsFixed(1))}"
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
                                                      ),
                                                      textAlign:
                                                          TextAlign.center,
                                                    ),
                                                    InkWell(
                                                      onTap: () {
                                                        productDetailsController
                                                            .getMinimumQuantity(
                                                                product
                                                                    .product[i]
                                                                    .id);
                                                        showAddToCartFromHomeBottomSheet(
                                                          context,
                                                          product
                                                              .product[i]
                                                              .productImages[0]
                                                              .imageUrl,
                                                          product
                                                              .product[i].name,
                                                          product
                                                              .product[i].price,
                                                          product.product[i].id,
                                                          product.product[i]
                                                              .minOrderQuantity,
                                                          product.product[i]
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
                                                const Spacer(),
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
