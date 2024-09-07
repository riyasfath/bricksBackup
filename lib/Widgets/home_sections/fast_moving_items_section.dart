import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/home_controller/FastMovingItemsController.dart';
import 'package:bricksnmix/Screens/product_details_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FastingMovingItemsSection extends StatelessWidget {
  const FastingMovingItemsSection({super.key});

  @override
  Widget build(BuildContext context) {
    const String baseUrl = 'https://2d79-111-92-96-30.ngrok-free.app/';
    final FastmovingItemsController fastmovingItemsController =
        Get.put(FastmovingItemsController());

    ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());

    fastmovingItemsController.onInit();

    return SizedBox(
      width: double.infinity,
      height: MediaQuery.of(context).size.height / 1.52,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(ResponsiveInfo.isMobile(context) ? 8 : 12),
            child: Text(
              "Fast Moving Items",
              maxLines: 1,
              style: TextStyle(
                fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          GetBuilder(
              init: FastmovingItemsController(),
              builder: (controller) {
                return Obx(
                  () => controller.isLoading.isTrue
                      ? const Expanded(
                          child: Center(child: CircularProgressIndicator()),
                        )
                      : Expanded(
                          child: GridView.builder(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 4.0,
                              crossAxisSpacing: 4.0,
                            ),
                            itemCount: controller.productList.length,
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
                                                    child: Image.network(
                                                      Uri.parse(baseUrl)
                                                          .resolve(controller
                                                              .productList[
                                                                  index]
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
                                                        print(
                                                            'Error loading image: $error');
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
                                                          controller
                                                                  .productList[
                                                                      index]
                                                                  .offerPercent
                                                                  .isNotEmpty
                                                              ? controller
                                                                  .productList[
                                                                      index]
                                                                  .offerPercent
                                                              : '0',
                                                          textAlign:
                                                              TextAlign.center,
                                                          style:
                                                              const TextStyle(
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
                                                    controller
                                                        .productList[index]
                                                        .name,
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
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      SizedBox(
                                                        // flex: 1,
                                                        // color: Colors.black,
                                                        child: Text(
                                                          controller
                                                                  .productList[
                                                                      index]
                                                                  .price
                                                                  .isNotEmpty
                                                              ? "\$ ${controller.productList[index].price}"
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
                                                      ),
                                                      Container(
                                                        color: Colors.black,
                                                        // flex: 1,
                                                        child: Icon(
                                                          Icons.add_box_rounded,
                                                          color: Colors.green,
                                                          size: ResponsiveInfo
                                                                  .isMobile(
                                                                      context)
                                                              ? 18
                                                              : 23,
                                                        ),
                                                      )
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
                                      controller.productList[index].id);
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const ProductDetailsPage(),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                );
              }),
        ],
      ),
    );
  }
}
