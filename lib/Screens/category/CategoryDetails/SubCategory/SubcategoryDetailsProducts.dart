import 'package:bricksnmix/Controller/HomeCategoryController.dart';
import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingProductsController.dart';
import 'package:bricksnmix/Screens/cart/add_to_cart_bottom_sheet.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class SubcategoryDetailsProducts extends StatefulWidget {
  final int subcategoryId;
  const SubcategoryDetailsProducts({super.key, required this.subcategoryId});

  @override
  State<SubcategoryDetailsProducts> createState() =>
      _SubcategoryDetailsProductsState();
}

class _SubcategoryDetailsProductsState
    extends State<SubcategoryDetailsProducts> {
  final HomeCategoryController homeCategoryController =
      Get.put(HomeCategoryController());
  final ProductDetailsController productDetailsController =
      Get.put(ProductDetailsController());
  final RatingController ratingController = Get.put(RatingController());
  final Trendingproductscontroller trendingproductscontroller =
      Get.put(Trendingproductscontroller());

  @override
  void initState() {
    super.initState();
    homeCategoryController.getProductsUsingSubcategoryId(widget.subcategoryId);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Appcolors.pureWhite,
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(ResponsiveInfo.isMobile(context) ? 8 : 12),
            child: const Text(
              "Products",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Appcolors.black,
              ),
            ),
          ),
          GetBuilder<HomeCategoryController>(
            builder: (controller) {
              return Obx(
                () {
                  if (controller.isAllProductLoading.isTrue) {
                    return const SizedBox(
                      height: 150,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  if (controller.subCategoriesProductList.isEmpty) {
                    return const SizedBox(
                      height: 100,
                      child: Center(
                        child: Text(
                          "No Products Available in subcategory",
                          style: TextStyle(
                            fontSize: 14,
                            color: Appcolors.red,
                          ),
                        ),
                      ),
                    );
                  }

                  return Padding(
                    padding: EdgeInsets.fromLTRB(
                      ResponsiveInfo.isMobile(context) ? 10 : 15,
                      0,
                      ResponsiveInfo.isMobile(context) ? 10 : 15,
                      0,
                    ),
                    child: SizedBox(
                      height: ResponsiveInfo.isMobile(context) ? 390 : 400,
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
                                  (constraints.maxWidth / crossAxisCount) / 270,
                            ),
                            itemCount:
                                controller.subCategoriesProductList.length,
                            itemBuilder: (context, i) {
                              final product =
                                  controller.subCategoriesProductList[i];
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
                                    elevation: ResponsiveInfo.isMobile(context)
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
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                  ),
                                                  child: Text(
                                                    product.offerPercent
                                                            ?.toString() ??
                                                        '0',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontSize: ResponsiveInfo
                                                              .isMobile(context)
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
                                                  if (product.isWishlisted) {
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
                                                  homeCategoryController
                                                      .update();
                                                },
                                              ),
                                            ],
                                          ),
                                          Center(
                                            child: SizedBox(
                                              height: 65,
                                              width: 100,
                                              child: product
                                                      .productImages.isNotEmpty
                                                  ? Image.network(
                                                      product.productImages
                                                          .first.imageUrl,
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
                                          Text(
                                            product.name.length > 15
                                                ? "${product.name.substring(0, 10)}.."
                                                : product.name,
                                            maxLines: 1,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          RatingBar.builder(
                                            initialRating:
                                                product.productRating ?? 0.0,
                                            minRating: 1,
                                            direction: Axis.horizontal,
                                            allowHalfRating: true,
                                            itemCount: 5,
                                            ignoreGestures: true,
                                            itemSize: 14,
                                            itemBuilder: (context, _) =>
                                                const Icon(
                                              Icons.star,
                                              color: Appcolors.forestGreen,
                                            ),
                                            onRatingUpdate: (rating) {},
                                          ),
                                          Text(
                                            '(${product.productReviewCount} Reviews)',
                                            style: const TextStyle(
                                              fontSize: 10,
                                              color: Appcolors.textGrey,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                " ₹${product.price}",
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              InkWell(
                                                onTap: () {
                                                  productDetailsController
                                                      .getMinimumQuantity(
                                                          product.id);
                                                  showAddToCartFromHomeBottomSheet(
                                                    context,
                                                    product.productImages.first
                                                        .imageUrl,
                                                    product.name,
                                                    product.price,
                                                    product.id,
                                                    product.minOrderQuantity,
                                                    product.productRating
                                                        .toString(),
                                                  );
                                                },
                                                child: Container(
                                                  height: 15,
                                                  width: 35,
                                                  decoration: BoxDecoration(
                                                    color:
                                                        Appcolors.forestGreen,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            2),
                                                  ),
                                                  child: const Center(
                                                    child: Text(
                                                      "Add",
                                                      style: TextStyle(
                                                        color:
                                                            Appcolors.pureWhite,
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
