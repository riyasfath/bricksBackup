import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/home_controller/FastMovingItemsController.dart';
import 'package:bricksnmix/Controller/home_controller/NearestController.dart';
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

class NearestOurOffers extends StatefulWidget {
  const NearestOurOffers({super.key});

  @override
  State<NearestOurOffers> createState() => _NearestOurOffersState();
}

class _NearestOurOffersState extends State<NearestOurOffers> {
  @override
  Widget build(BuildContext context) {
    final FastmovingItemsController fastmovingItemsController =
        Get.put(FastmovingItemsController());
    final ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());
    final RatingController ratingController = Get.put(RatingController());
    Trendingproductscontroller trendingproductscontroller =
        Get.put(Trendingproductscontroller());
    String SERVER_URL = ApiConfig.baseUrl;

    return SizedBox(
      width: double.infinity,
      height: MediaQuery.of(context).size.width / 1.50,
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
                  "Our Offers",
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
          GetBuilder<NearestSuppliersController>(
            init: NearestSuppliersController(),
            builder: (controller) {
              return Obx(
                () => controller.supplierOfferProductLoading.isTrue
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
                                fastmovingItemsController.scrollController,
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.fromLTRB(
                              ResponsiveInfo.isMobile(context) ? 10 : 15,
                              0,
                              ResponsiveInfo.isMobile(context) ? 10 : 15,
                              0,
                            ),
                            itemCount:
                                controller.supplierOfferProductList.length,
                            itemBuilder: (context, i) {
                              final product =
                                  controller.supplierOfferProductList[i];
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
                                      builder: (context) => ProductDetailsPage(
                                        prodId: product.id,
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
                                                    controller
                                                            .supplierOfferProductList[
                                                                i]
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
                                                  controller
                                                          .supplierOfferProductList[
                                                              i]
                                                          .isWishlisted
                                                      ? Icons.favorite
                                                      : Icons.favorite_border,
                                                  color: controller
                                                          .supplierOfferProductList[
                                                              i]
                                                          .isWishlisted
                                                      ? Appcolors.red
                                                      : Appcolors.black,
                                                ),
                                                onPressed: () {
                                                  setState(() {
                                                    if (controller
                                                        .supplierOfferProductList[
                                                            i]
                                                        .isWishlisted) {
                                                      productDetailsController
                                                          .deleteFromWishlist(
                                                              controller
                                                                  .supplierOfferProductList[
                                                                      i]
                                                                  .id);
                                                    } else {
                                                      productDetailsController
                                                          .addToWishlist(controller
                                                              .supplierOfferProductList[
                                                                  i]
                                                              .id);
                                                    }
                                                    controller
                                                            .supplierOfferProductList[
                                                                i]
                                                            .isWishlisted =
                                                        !controller
                                                            .supplierOfferProductList[
                                                                i]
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
                                            child: product.productImages
                                                        .isNotEmpty &&
                                                    product.productImages[0]
                                                        .imageUrl.isNotEmpty
                                                ? Image.network(
                                                    "$SERVER_URL${product.productImages[0].imageUrl}",
                                                    fit: BoxFit.cover,
                                                    errorBuilder: (context,
                                                            error,
                                                            stackTrace) =>
                                                        Image.asset(Assets
                                                            .noImageAvailable),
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
                                                  controller
                                                              .supplierOfferProductList[
                                                                  i]
                                                              .name
                                                              .length >
                                                          9
                                                      ? '${controller.supplierOfferProductList[i].name.substring(0, 7)}..'
                                                      : controller
                                                          .supplierOfferProductList[
                                                              i]
                                                          .name,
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
                                                  initialRating: controller
                                                          .supplierOfferProductList[
                                                              i]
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
                                                  '(${controller.supplierOfferProductList[i].productReviewCount} Reviews)',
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
                                                      "\$ ${double.parse(product.price.toStringAsFixed(1))}",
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
                                                                controller
                                                                    .supplierOfferProductList[
                                                                        i]
                                                                    .id);
                                                        showAddToCartFromHomeBottomSheet(
                                                          context,
                                                          controller
                                                              .supplierOfferProductList[
                                                                  i]
                                                              .productImages[0]
                                                              .imageUrl,
                                                          controller
                                                              .supplierOfferProductList[
                                                                  i]
                                                              .name,
                                                          controller
                                                              .supplierOfferProductList[
                                                                  i]
                                                              .price,
                                                          controller
                                                              .supplierOfferProductList[
                                                                  i]
                                                              .id,
                                                          controller
                                                              .supplierOfferProductList[
                                                                  i]
                                                              .minOrderQuantity,
                                                          controller
                                                              .supplierOfferProductList[
                                                                  i]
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
