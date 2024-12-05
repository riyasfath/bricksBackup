import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/SubcategoryController.dart';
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
    Get.put(ProductController());
    ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());
    final RatingController ratingController = Get.put(RatingController());

    return Column(
      children: [
        GetBuilder<ProductController>(
          init: ProductController(),
          builder: (controller) {
            return Obx(
              () => controller.isLoading.isTrue
                  ? const SizedBox(
                      height: 200,
                      child: Center(child: CircularProgressIndicator()),
                    )
                  : SizedBox(
                      height: ResponsiveInfo.isMobile(context)
                          ? 400
                          : 450, // Adjust height
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          // Calculate the number of items per row based on screen width
                          int crossAxisCount = constraints.maxWidth ~/
                              200; // Adjust item width dynamically

                          return GridView.builder(
                            scrollDirection:
                                Axis.horizontal, // Horizontal scroll
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 5,
                              crossAxisSpacing: 5,
                              childAspectRatio:
                                  (constraints.maxWidth / crossAxisCount) / 220,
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
                                      builder: (context) => ProductDetailsPage(
                                          prodId: product.id),
                                    ),
                                  );
                                },
                                child: Card(
                                  color: Appcolors.pureWhite,
                                  elevation: 5,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    side: const BorderSide(
                                        color: Appcolors.grey, width: 1),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 8.0, right: 5.0),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            // Discount Tag
                                            Container(
                                              width: 40,
                                              padding: const EdgeInsets.all(5),
                                              decoration: BoxDecoration(
                                                color: Appcolors.red,
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              child: Text(
                                                product.offerPercent
                                                        ?.toString() ??
                                                    '0',
                                                textAlign: TextAlign.center,
                                                style: const TextStyle(
                                                  fontSize: 10,
                                                  color: Colors.white,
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
                                              ),
                                              onPressed: () {
                                                setState(() {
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
                                                  productDetailsController
                                                      .productList
                                                      .refresh();
                                                });
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 70,
                                        width: 90,
                                        child: product.productImages.isNotEmpty
                                            ? Image.network(
                                                product
                                                    .productImages[0].imageUrl,
                                                fit: BoxFit.cover,
                                                errorBuilder: (context, error,
                                                        stackTrace) =>
                                                    Image.asset(Assets
                                                        .noImageAvailable),
                                              )
                                            : Image.asset(
                                                Assets.noImageAvailable),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              product.name,
                                              maxLines: 1,
                                              style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Text(
                                              product.price != null
                                                  ? "\$ ${product.price}"
                                                  : "0",
                                              style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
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
        ),
      ],
    );
  }
}
