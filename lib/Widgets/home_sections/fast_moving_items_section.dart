import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/home_controller/FastMovingItemsController.dart';
import 'package:bricksnmix/Screens/cart/add_to_cart_bottom_sheet.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import '../../generated/appColors.dart';

class FastMovingItemsSection extends StatefulWidget {
  const FastMovingItemsSection({super.key});

  @override
  State<FastMovingItemsSection> createState() => _FastMovingItemsSectionState();
}

class _FastMovingItemsSectionState extends State<FastMovingItemsSection> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final FastmovingItemsController fastmovingItemsController =
        Get.put(FastmovingItemsController());
    final ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());
    final RatingController ratingController = Get.put(RatingController());

    return SizedBox(
      width: double.infinity,
      height: MediaQuery.of(context).size.width / 1.40,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(
            () => fastmovingItemsController.isLoading.isTrue
                ? const SizedBox(
                    height: 200,
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  )
                : Column(
                    children: [
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          maxHeight: isExpanded
                              ? MediaQuery.of(context).size.height * 0.8
                              : MediaQuery.of(context).size.height * 0.6,
                        ),
                        child: GridView.builder(
                          shrinkWrap: true,
                          // physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 2.0,
                            crossAxisSpacing: 2.0,
                          ),
                          itemCount: isExpanded
                              ? fastmovingItemsController.productList.length
                              : fastmovingItemsController.productList.length > 2
                                  ? 2
                                  : fastmovingItemsController
                                      .productList.length,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              child: Center(
                                child: Padding(
                                  padding: EdgeInsets.all(
                                      ResponsiveInfo.isMobile(context)
                                          ? 5
                                          : 10),
                                  child: Container(
                                    width: ResponsiveInfo.isMobile(context)
                                        ? 150
                                        : 170,
                                    padding: const EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                      top: 5,
                                      bottom: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.black26,
                                      ),
                                      borderRadius: const BorderRadius.all(
                                        Radius.circular(10),
                                      ),
                                      color: Appcolors.pureWhite,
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
                                                    fastmovingItemsController
                                                            .productList[index]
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
                                                  fastmovingItemsController
                                                          .productList[index]
                                                          .isWishlisted
                                                      ? Icons.favorite
                                                      : Icons.favorite_border,
                                                  color:
                                                      fastmovingItemsController
                                                              .productList[
                                                                  index]
                                                              .isWishlisted
                                                          ? Appcolors.red
                                                          : Appcolors.black,
                                                ),
                                                onPressed: () {
                                                  setState(() {
                                                    if (fastmovingItemsController
                                                        .productList[index]
                                                        .isWishlisted) {
                                                      productDetailsController
                                                          .deleteFromWishlist(
                                                              fastmovingItemsController
                                                                  .productList[
                                                                      index]
                                                                  .id);
                                                    } else {
                                                      productDetailsController
                                                          .addToWishlist(
                                                              fastmovingItemsController
                                                                  .productList[
                                                                      index]
                                                                  .id);
                                                    }
                                                    fastmovingItemsController
                                                            .productList[index]
                                                            .isWishlisted =
                                                        !fastmovingItemsController
                                                            .productList[index]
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
                                            height: 50,
                                            width: 90,
                                            child: fastmovingItemsController
                                                        .productList[index]
                                                        .productImages
                                                        .isNotEmpty &&
                                                    fastmovingItemsController
                                                        .productList[index]
                                                        .productImages[0]
                                                        .imageUrl
                                                        .isNotEmpty
                                                ? Image.network(
                                                    Uri.tryParse(fastmovingItemsController
                                                                    .productList[
                                                                        index]
                                                                    .productImages[
                                                                        0]
                                                                    .imageUrl)
                                                                ?.isAbsolute ==
                                                            true
                                                        ? fastmovingItemsController
                                                            .productList[index]
                                                            .productImages[0]
                                                            .imageUrl
                                                        : Uri.parse(fastmovingItemsController
                                                                .productList[
                                                                    index]
                                                                .productImages[
                                                                    0]
                                                                .imageUrl
                                                                .replaceFirst(
                                                                    RegExp(
                                                                        r'^/+'),
                                                                    ""))
                                                            .toString(),
                                                    fit: BoxFit.cover,
                                                    loadingBuilder: (context,
                                                        child,
                                                        loadingProgress) {
                                                      if (loadingProgress ==
                                                          null) {
                                                        return child;
                                                      } else {
                                                        return const Center(
                                                            child:
                                                                CircularProgressIndicator());
                                                      }
                                                    },
                                                    errorBuilder: (context,
                                                        error, stackTrace) {
                                                      return Image.asset(Assets
                                                          .noImageAvailable);
                                                    },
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
                                                  fastmovingItemsController
                                                              .productList[
                                                                  index]
                                                              .name
                                                              .length >
                                                          9
                                                      ? '${fastmovingItemsController.productList[index].name.substring(0, 7)}..'
                                                      : fastmovingItemsController
                                                          .productList[index]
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
                                                  initialRating:
                                                      fastmovingItemsController
                                                              .productList[0]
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
                                                  '(${fastmovingItemsController.productList[index].productReviewCount} Reviews)',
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
                                                      fastmovingItemsController
                                                                  .productList[
                                                                      index]
                                                                  .price !=
                                                              null
                                                          ? "\$ ${double.parse(fastmovingItemsController.productList[index].price.toStringAsFixed(1))}"
                                                          // ? "\$ ${fastmovingItemsController.productList[index].price}"
                                                          : "0",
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
                                                        // print(
                                                        //     "Image URL: ${fastmovingItemsController.productList[index].productImages[0].imageUrl}");
                                                        productDetailsController
                                                            .getMinimumQuantity(
                                                                fastmovingItemsController
                                                                    .productList[
                                                                        index]
                                                                    .id);
                                                        showAddToCartFromHomeBottomSheet(
                                                          context,
                                                          fastmovingItemsController
                                                              .productList[
                                                                  index]
                                                              .productImages[0]
                                                              .imageUrl,
                                                          fastmovingItemsController
                                                              .productList[
                                                                  index]
                                                              .name,
                                                          fastmovingItemsController
                                                              .productList[
                                                                  index]
                                                              .price,
                                                          fastmovingItemsController
                                                              .productList[
                                                                  index]
                                                              .id,
                                                          fastmovingItemsController
                                                              .productList[
                                                                  index]
                                                              .minOrderQuantity,
                                                          fastmovingItemsController
                                                              .productList[
                                                                  index]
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
                                                                  .circular(2),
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
                                                )
                                              ],
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              onTap: () {
                                productDetailsController.getSingleProduct(
                                  fastmovingItemsController
                                      .productList[index].id,
                                );

                                ratingController.getReviews(
                                  fastmovingItemsController
                                      .productList[index].id,
                                );
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ProductDetailsPage(
                                      prodId: fastmovingItemsController
                                          .productList[index].id,
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            isExpanded = !isExpanded;
                          });
                        },
                        child: Text(
                          isExpanded ? "View Less" : "View More",
                          style: TextStyle(
                            fontSize:
                                ResponsiveInfo.isMobile(context) ? 15 : 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
