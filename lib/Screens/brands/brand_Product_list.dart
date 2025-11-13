import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/home_controller/BrandController.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BrandProductListSection extends StatefulWidget {
  final String brandId;
  const BrandProductListSection({super.key, required this.brandId});

  @override
  State<BrandProductListSection> createState() =>
      _BrandProductListSectionState();
}

class _BrandProductListSectionState extends State<BrandProductListSection> {
  Brandcontroller brandController = Get.put(Brandcontroller());
  ProductDetailsController productDetailsController =
      Get.put(ProductDetailsController());
  final RatingController ratingController = Get.put(RatingController());
  String SERVER_URL = ApiConfig.baseUrl;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    return Obx(() {
      if (brandController.isbrandProductLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (brandController.brandProductList.isEmpty) {
        return Padding(
          padding: EdgeInsets.only(top: height * 0.02),
          child: Center(
            child: Image.asset(
              Assets.noProductFound,
              width: width * 0.5,
              height: height * 0.3,
              color: Appcolors.black,
            ),
          ),
        );
      }

      const int columns = 3;
      int rows = (brandController.brandProductList.length <= columns) ? 1 : 3;

      return SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (int i = 0;
                        i <
                            (brandController.brandProductList.length /
                                    (rows * columns))
                                .ceil();
                        i++)
                      Column(
                        children: [
                          for (int row = 0; row < rows; row++)
                            SizedBox(
                              height:
                                  ResponsiveInfo.isMobile(context) ? 220 : 220,
                              width: MediaQuery.of(context).size.width,
                              child: GridView.builder(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: columns,
                                  crossAxisSpacing: 0.1,
                                  mainAxisSpacing: 0.1,
                                  childAspectRatio: 0.65,
                                ),
                                itemCount: columns,
                                itemBuilder: (context, index) {
                                  int categoryIndex = i * columns * rows +
                                      row * columns +
                                      index;

                                  // FIX: Check bounds first
                                  if (categoryIndex >=
                                      brandController.brandProductList.length) {
                                    return const SizedBox.shrink();
                                  }

                                  // FIX: Get product using categoryIndex instead of index
                                  var product = brandController
                                      .brandProductList[categoryIndex];

                                  return GestureDetector(
                                    onTap: () {
                                      productDetailsController
                                          .getSingleProduct(product.id);
                                      ratingController.getReviews(product.id);
                                      productDetailsController
                                          .getSimilarProduct(product.id);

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
                                      elevation:
                                          ResponsiveInfo.isMobile(context)
                                              ? 5
                                              : 10,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        side: const BorderSide(
                                            color: Appcolors.grey, width: 1),
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                left: 8.0, right: 5.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
                                                    child: Container(
                                                      height: height * 0.026,
                                                      width: width * 0.1,
                                                      padding: EdgeInsets.all(
                                                          ResponsiveInfo
                                                                  .isMobile(
                                                                      context)
                                                              ? 3
                                                              : 5),
                                                      decoration: BoxDecoration(
                                                        color: Appcolors.red,
                                                        border: Border.all(
                                                            color:
                                                                Appcolors.red),
                                                        borderRadius:
                                                            const BorderRadius
                                                                .all(
                                                          Radius.circular(5),
                                                        ),
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          product.offerPercent
                                                                  ?.toString() ??
                                                              '0',
                                                          textAlign:
                                                              TextAlign.center,
                                                          style:
                                                              const TextStyle(
                                                            fontSize: 10,
                                                            color: Appcolors
                                                                .pureWhite,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                          textScaler:
                                                              TextScaler.linear(
                                                            MediaQuery.of(
                                                                    context)
                                                                .textScaler
                                                                .scale(1.0),
                                                          ),
                                                        ),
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
                                          ),
                                          Center(
                                            child: SizedBox(
                                              height: height * 0.1,
                                              width: width * 0.22,
                                              child: Uri.tryParse(product
                                                              .productImages[0]
                                                              .imageUrl)
                                                          ?.isAbsolute ==
                                                      false
                                                  ? Image.network(
                                                      '$SERVER_URL${product.productImages[0].imageUrl}',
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
                                                  left: 18, right: 12),
                                              child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      product.name.length > 9
                                                          ? '${product.name.substring(0, 7)}..'
                                                          : product.name,
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: const TextStyle(
                                                        color: Appcolors.black,
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                      textAlign:
                                                          TextAlign.center,
                                                      textScaler:
                                                          TextScaler.linear(
                                                        MediaQuery.of(context)
                                                            .textScaler
                                                            .scale(1.0),
                                                      ),
                                                    ),
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          "₹ ${double.parse(product.price.toStringAsFixed(1))}",
                                                          maxLines: 2,
                                                          style:
                                                              const TextStyle(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                          textAlign:
                                                              TextAlign.center,
                                                          textScaler:
                                                              TextScaler.linear(
                                                            MediaQuery.of(
                                                                    context)
                                                                .textScaler
                                                                .scale(1.0),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ]),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
