import 'dart:io';
import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/home_controller/FastMovingItemsController.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FastMovingItemsSection extends StatefulWidget {
  const FastMovingItemsSection({super.key});

  @override
  State<FastMovingItemsSection> createState() => _FastMovingItemsSectionState();
}

class _FastMovingItemsSectionState extends State<FastMovingItemsSection> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    String SERVER_URL = ApiConfig.baseUrl;
    final FastmovingItemsController fastmovingItemsController =
        Get.put(FastmovingItemsController());
    final ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());
    final RatingController ratingController = Get.put(RatingController());

    return SizedBox(
      width: double.infinity,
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
                      // Use ConstrainedBox to give the GridView a fixed height
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          maxHeight: isExpanded
                              ? MediaQuery.of(context).size.height * 0.6
                              : MediaQuery.of(context).size.height * 0.3,
                        ),
                        child: GridView.builder(
                          shrinkWrap: true,
                          // physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 4.0,
                            crossAxisSpacing: 4.0,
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
                                        : 180,
                                    height: ResponsiveInfo.isMobile(context)
                                        ? 185
                                        : 215,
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
                                          Radius.circular(10)),
                                      color: Colors.white,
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
                                              Center(
                                                child: SizedBox(
                                                  height: 90,
                                                  width: 90,
                                                  child: fastmovingItemsController
                                                              .productList[
                                                                  index]
                                                              .productImages
                                                              .isNotEmpty &&
                                                          fastmovingItemsController
                                                              .productList[
                                                                  index]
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
                                                                  .productList[
                                                                      index]
                                                                  .productImages[
                                                                      0]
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
                                                          errorBuilder:
                                                              (context, error,
                                                                  stackTrace) {
                                                            return Image.asset(
                                                                Assets
                                                                    .noImageAvailable);
                                                          },
                                                        )
                                                      : Image.asset(Assets
                                                          .noImageAvailable),
                                                ),
                                                // child: SizedBox(
                                                //   height: 90,
                                                //   width: 90,
                                                //   child: Uri.tryParse(fastmovingItemsController
                                                //                   .productList[
                                                //                       index]
                                                //                   .productImages[
                                                //                       0]
                                                //                   .imageUrl)
                                                //               ?.isAbsolute ==
                                                //           false
                                                //       ? Image.network(
                                                //           fastmovingItemsController
                                                //               .productList[
                                                //                   index]
                                                //               .productImages[0]
                                                //               .imageUrl,
                                                //           fit: BoxFit.cover,
                                                //           errorBuilder: (context,
                                                //                   error,
                                                //                   stackTrace) =>
                                                //               Image.asset(Assets
                                                //                   .noImageAvailable),
                                                //         )
                                                //       : Image.asset(
                                                //           Assets
                                                //               .noImageAvailable,
                                                //         ),
                                                // ),
                                                // child: SizedBox(
                                                //   height: 90,
                                                //   width: 90,
                                                //   child: fastmovingItemsController
                                                //                   .productList[
                                                //                       index]
                                                //                   .productImages[
                                                //                       0]
                                                //                   .imageUrl !=
                                                //               null &&
                                                //           Uri.tryParse(fastmovingItemsController
                                                //                   .productList[
                                                //                       index]
                                                //                   .productImages[
                                                //                       0]
                                                //                   .imageUrl!)!
                                                //               .isAbsolute == false
                                                //       ? Image.network(
                                                //           '$SERVER_URL${fastmovingItemsController.productList[index].productImages[0].imageUrl}',
                                                //           fit: BoxFit.cover,
                                                //           errorBuilder: (context,
                                                //                   error,
                                                //                   stackTrace) =>
                                                //               Image.asset(Assets
                                                //                   .noImageAvailable),
                                                //         )
                                                //       : Image.asset(
                                                //           Assets
                                                //               .noImageAvailable,
                                                //         ),
                                                // ),
                                              ),
                                              Align(
                                                alignment:
                                                    FractionalOffset.topRight,
                                                child: Padding(
                                                  padding: EdgeInsets.all(
                                                    ResponsiveInfo.isMobile(
                                                            context)
                                                        ? 5
                                                        : 8,
                                                  ),
                                                  child: Container(
                                                    width:
                                                        ResponsiveInfo.isMobile(
                                                                context)
                                                            ? 40
                                                            : 50,
                                                    height: 22,
                                                    padding: EdgeInsets.all(
                                                      ResponsiveInfo.isMobile(
                                                              context)
                                                          ? 3
                                                          : 5,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: Colors.red,
                                                      border: Border.all(
                                                        color: Colors.red,
                                                      ),
                                                      borderRadius:
                                                          const BorderRadius
                                                              .all(
                                                        Radius.circular(5),
                                                      ),
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        fastmovingItemsController
                                                                    .productList[
                                                                        index]
                                                                    .offerPercent !=
                                                                null
                                                            ? fastmovingItemsController
                                                                .productList[
                                                                    index]
                                                                .offerPercent
                                                                .toString()
                                                            : '0',
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: const TextStyle(
                                                          fontSize: 10,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              )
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
                                                Text(
                                                  fastmovingItemsController
                                                      .productList[index].name,
                                                  maxLines: 2,
                                                  style: TextStyle(
                                                    fontSize:
                                                        ResponsiveInfo.isMobile(
                                                                context)
                                                            ? 13
                                                            : 15,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  textAlign: TextAlign.center,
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
                                                          ? "\$ ${fastmovingItemsController.productList[index].price}"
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
                                                    Icon(
                                                      Icons.add_box_rounded,
                                                      color: Colors.green,
                                                      size: ResponsiveInfo
                                                              .isMobile(context)
                                                          ? 18
                                                          : 23,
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
