import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/home_controller/FastMovingItemsController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingProductsController.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryDetailsProducts extends StatefulWidget {
  const CategoryDetailsProducts({super.key});

  @override
  State<CategoryDetailsProducts> createState() => _CategoryDetailsProductsState();
}

class _CategoryDetailsProductsState extends State<CategoryDetailsProducts> {
  @override
  Widget build(BuildContext context) {
    final FastmovingItemsController fastmovingItemsController =
        Get.put(FastmovingItemsController());
    final ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());
    final RatingController ratingController = Get.put(RatingController());
    Trendingproductscontroller trendingproductscontroller =
        Get.put(Trendingproductscontroller());

    return Container(
      width: double.infinity,
      color: Appcolors.pureWhite,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding:
                    EdgeInsets.all(ResponsiveInfo.isMobile(context) ? 8 : 12),
                child: Text(
                  "Product",
                  maxLines: 1,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Appcolors.black,
                  ),
                  textAlign: TextAlign.center,
                  textScaler: TextScaler.linear(
                      MediaQuery.of(context).textScaler.scale(1.0)),
                ),
              ),
            ],
          ),
          GetBuilder<FastmovingItemsController>(
            init: FastmovingItemsController(),
            builder: (controller) {
              return Obx(
                () => controller.isLoading.isTrue
                    ? const SizedBox(
                        height: 150,
                        child: Center(child: CircularProgressIndicator()),
                      )
                    : GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3, // 3 columns
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 0.7,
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
                                      ProductDetailsPage(prodId: product.id),
                                ),
                              );
                            },
                            child: Card(
                              color: Appcolors.pureWhite,
                              elevation: 5,
                              shape: RoundedRectangleBorder(
                                side: const BorderSide(
                                    color: Appcolors.grey, width: 1),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Center(
                                    child: SizedBox(
                                      height: 70,
                                      width: 90,
                                      child: product.productImages.isNotEmpty &&
                                              product.productImages[0].imageUrl
                                                  .isNotEmpty
                                          ? Image.network(
                                              product.productImages[0].imageUrl,
                                              fit: BoxFit.cover,
                                              errorBuilder: (context, error,
                                                      stackTrace) =>
                                                  Image.asset(
                                                      Assets.noImageAvailable),
                                            )
                                          : Image.asset(
                                              Assets.noImageAvailable),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            product.name.length > 15
                                                ? '${product.name.substring(0, 10)}..'
                                                : product.name,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              color: Appcolors.black,
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            product.price != null
                                                ? "₹${double.parse(product.price.toStringAsFixed(1))}"
                                                : "₹0",
                                            maxLines: 2,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ]),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              );
            },
          ),
        ],
      ),
    );
  }
}
