import 'package:bricksnmix/Controller/HomeController.dart';
import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingProductsController.dart';
import 'package:bricksnmix/Screens/product_details_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TrendingProductsSections extends StatelessWidget {
  const TrendingProductsSections({super.key});

  @override
  Widget build(BuildContext context) {
    const String baseUrl = 'https://2d79-111-92-96-30.ngrok-free.app/';

    Trendingproductscontroller trendingproductscontroller =
        Get.put(Trendingproductscontroller());
    ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());

    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.width / 1.40,
      color: const Color(0xffEAFFC8),
      child: Column(
        children: [
          const SizedBox(
            height: 5,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding:
                    EdgeInsets.all(ResponsiveInfo.isMobile(context) ? 8 : 12),
                child: Text(
                  "Trending Products",
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
                    fontWeight: FontWeight.bold,
                    color: Appcolors.navyBlue,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              InkWell(
                onTap: () {
                  trendingproductscontroller.scrollToRight();
                },
                child: Padding(
                  padding:
                      EdgeInsets.all(ResponsiveInfo.isMobile(context) ? 8 : 12),
                  child: Image.asset(
                    'assets/homecategory/rightcirclearrow.png',
                    width: 30,
                    height: 30,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ],
          ),
          GetBuilder(
            init: Trendingproductscontroller(),
            builder: (controller) {
              return Obx(
                () => controller.isLoading.isTrue
                    ? const CircularProgressIndicator()
                    : MediaQuery.removePadding(
                        context: context,
                        removeBottom: false,
                        removeLeft: false,
                        removeRight: false,
                        removeTop: false,
                        child: SizedBox(
                          width: double.infinity,
                          height: ResponsiveInfo.isMobile(context) ? 200 : 220,
                          child: ListView(
                            controller:
                                trendingproductscontroller.scrollController,
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.fromLTRB(
                              ResponsiveInfo.isMobile(context) ? 10 : 15,
                              0,
                              ResponsiveInfo.isMobile(context) ? 10 : 15,
                              0,
                            ),
                            children: List.generate(
                              controller.productList.length,
                              // 5,
                              (i) => GestureDetector(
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
                                    child: Card(
                                      color: Colors.white,
                                      elevation:
                                          ResponsiveInfo.isMobile(context)
                                              ? 5
                                              : 10,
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
                                                    child: Image.network(
                                                      Uri.parse(baseUrl)
                                                          .resolve(controller
                                                              .productList[i]
                                                              .image)
                                                          .toString(),
                                                      fit: BoxFit.fill,
                                                      loadingBuilder: (BuildContext
                                                              context,
                                                          Widget child,
                                                          ImageChunkEvent?
                                                              loadingProgress) {
                                                        if (loadingProgress ==
                                                            null) return child;
                                                        return Center(
                                                          child:
                                                              CircularProgressIndicator(
                                                            value: loadingProgress
                                                                        .expectedTotalBytes !=
                                                                    null
                                                                ? loadingProgress
                                                                        .cumulativeBytesLoaded /
                                                                    (loadingProgress
                                                                            .expectedTotalBytes ??
                                                                        1)
                                                                : null,
                                                          ),
                                                        );
                                                      },
                                                      errorBuilder:
                                                          (BuildContext context,
                                                              Object error,
                                                              StackTrace?
                                                                  stackTrace) {
                                                        // Logs the error to the console for debugging purposes
                                                        print(
                                                            'Error loading image: $error');
                                                        // Display a placeholder image if the image cannot be loaded
                                                        return Image.asset(
                                                            'assets/images/placeholder.png'); // Ensure this asset exists
                                                      },
                                                    ),
                                                  ),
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
                                                      width: ResponsiveInfo
                                                              .isMobile(context)
                                                          ? 40
                                                          : 50,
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
                                                      child: Text(
                                                        controller
                                                                .productList[i]
                                                                .offerPercent
                                                                .isNotEmpty
                                                            ? controller
                                                                .productList[i]
                                                                .offerPercent
                                                            : '0',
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
                                                  Text(
                                                    controller
                                                        .productList[i].name,
                                                    maxLines: 2,
                                                    style: TextStyle(
                                                      fontSize: ResponsiveInfo
                                                              .isMobile(context)
                                                          ? 13
                                                          : 15,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                  Text(
                                                    "200 x 100 x 150",
                                                    maxLines: 2,
                                                    style: TextStyle(
                                                      fontSize: ResponsiveInfo
                                                              .isMobile(context)
                                                          ? 11
                                                          : 13,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.black26,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                  Row(
                                                    children: [
                                                      Text(
                                                        controller
                                                                .productList[i]
                                                                .price
                                                                .isNotEmpty
                                                            ? "\$ ${controller.productList[i].price}"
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
                                ),
                                onTap: () {
                                  productDetailsController.getSingleProduct(
                                      controller.productList[i].id);
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const ProductDetailsPage(),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
              );
            },
          )
        ],
      ),
    );
  }
}
