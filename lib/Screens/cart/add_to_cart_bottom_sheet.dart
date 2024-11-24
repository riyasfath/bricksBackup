import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/WishlistController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

void showAddToCartFromHomeBottomSheet(
  BuildContext context,
  String? productImages,
  String productName,
  double totalPrice,
  int productId,
  int quantity,
  String productRating,
) {
  ProductDetailsController productDetailsController =
      Get.put(ProductDetailsController());
  productDetailsController.changeIndex();
  String SERVER_URL = ApiConfig.baseUrl;
  int selectedQuantity = 0;
  var screenSize = MediaQuery.of(context).size;
  var width = screenSize.width;
  var height = screenSize.height;
  Get.lazyPut(() => CartController());
  Get.lazyPut(() => WishlistController());

  final CartController cartController = Get.find<CartController>();
  final WishlistController wishlistController = Get.find<WishlistController>();
  print("image url : $productImages");
  showModalBottomSheet<void>(
    context: context,
    builder: (BuildContext context) {
      return Container(
        height: height * 0.40,
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Appcolors.pureWhite,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: <Widget>[
              SizedBox(
                height: height * 0.01,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Choose Options",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: const Icon(
                      Icons.close,
                    ),
                  )
                ],
              ),
              SizedBox(
                height: height * 0.01,
              ),
              const Divider(),
              SizedBox(
                height: height * 0.1,
                child: Row(
                  children: [
                    SizedBox(
                      width: width * 0.02,
                    ),

                    SizedBox(
                      height: double.infinity,
                      width: width * 0.33,
                      child: Uri.tryParse(productImages!)?.isAbsolute == true
                          ? Image.network(
                              productImages!,
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Image.asset(
                                Assets.noImageAvailable,
                                height: 100,
                                width: 100,
                                fit: BoxFit.fill,
                              ),
                            )
                          : Image.network(
                              '$SERVER_URL$productImages',
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Image.asset(
                                Assets.noImageAvailable,
                                height: 100,
                                width: 100,
                                fit: BoxFit.fill,
                              ),
                            ),
                    ),

                    // SizedBox(
                    //   height: double.infinity,
                    //   width: width * 0.33,
                    //   child: Uri.tryParse(productImages!)?.isAbsolute == false
                    //       ? isServerUrl
                    //           ? Image.network(
                    //               '$SERVER_URL$productImages',
                    //               height: 100,
                    //               width: 100,
                    //               fit: BoxFit.cover,
                    //               errorBuilder: (context, error, stackTrace) =>
                    //                   Image.asset(
                    //                 Assets.noImageAvailable,
                    //                 height: 100,
                    //                 width: 100,
                    //                 fit: BoxFit.fill,
                    //               ),
                    //             )
                    //           : Image.network(
                    //               productImages,
                    //               height: 100,
                    //               width: 100,
                    //               fit: BoxFit.cover,
                    //               errorBuilder: (context, error, stackTrace) =>
                    //                   Image.asset(
                    //                 Assets.noImageAvailable,
                    //                 height: 100,
                    //                 width: 100,
                    //                 fit: BoxFit.fill,
                    //               ),
                    //             )
                    //       : Image.asset(
                    //           Assets.noImageAvailable,
                    //           height: 100,
                    //           width: 100,
                    //           fit: BoxFit.fill,
                    //         ),
                    // ),
                    const SizedBox(
                      width: 15,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          productName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          "💲${totalPrice.toStringAsFixed(2)}",
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        RatingBar.builder(
                          initialRating: double.parse(productRating),
                          minRating: 1,
                          direction: Axis.horizontal,
                          allowHalfRating: true,
                          itemCount: 5,
                          ignoreGestures: true,
                          itemSize: 20,
                          itemBuilder: (context, _) => const Icon(
                            Icons.star,
                            color: Appcolors.forestGreen,
                            //size: 2,
                          ),
                          onRatingUpdate: (rating) {
                            print(rating);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: height * 0.01,
              ),
              const Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Select the minimum quantity: ",
                  style: TextStyle(
                    color: Appcolors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(
                height: height * 0.01,
              ),
              Obx(
                () => productDetailsController.isMinimumQuantityLoading.isTrue
                    ? const CircularProgressIndicator()
                    : SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            for (int i = 1;
                                i <=
                                    productDetailsController
                                        .minimumQuantityList[0].quantityCount;
                                i++) ...[
                              Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  splashColor:
                                      Appcolors.forestGreen.withOpacity(0.3),
                                  highlightColor:
                                      Appcolors.forestGreen.withOpacity(0.1),
                                  onTap: () {
                                    productDetailsController
                                        .selectedIndex.value = i;
                                    selectedQuantity = productDetailsController
                                        .minimumQuantityList[0]
                                        .getQuantityByIndex(i);
                                  },
                                  child: Ink(
                                    decoration: BoxDecoration(
                                      color: productDetailsController
                                                  .selectedIndex.value ==
                                              i
                                          ? Appcolors.forestGreen
                                              .withOpacity(0.6)
                                          : Appcolors.forestGreen
                                              .withOpacity(0.1),
                                      border: Border.all(
                                          color: Appcolors.forestGreen),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: width * 0.05,
                                        vertical: height * 0.015,
                                      ),
                                      child: Text(
                                        "${productDetailsController.minimumQuantityList[0].getQuantityByIndex(i)}",
                                        style: TextStyle(
                                          fontSize: width * 0.04,
                                          color: Appcolors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              if (i <
                                  productDetailsController
                                      .minimumQuantityList[0].quantityCount)
                                SizedBox(
                                  width: width * 0.035,
                                ),
                            ],
                          ],
                        ),
                      ),
              ),
              const Divider(),
              InkWell(
                onTap: () {
                  if (selectedQuantity == 0) {
                    null;
                  } else {
                    cartController.addToCart(productId, selectedQuantity);
                    Get.back();
                  }
                },
                child: Container(
                  height: height * 0.052,
                  width: width * 0.43,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: Appcolors.forestGreen,
                  ),
                  child: const Center(
                    child: Text(
                      "Add To Cart",
                      style: TextStyle(
                        color: Appcolors.pureWhite,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
