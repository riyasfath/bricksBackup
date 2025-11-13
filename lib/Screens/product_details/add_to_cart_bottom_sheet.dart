import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Screens/cart/old_my_cart.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showAddtoCartBottomSheet(
  BuildContext context,
  int prodId,
  String prodName,
  double prodPrice,
  int prodQuantity,
  String prodImage,
) {
  CartController cartController = Get.put(CartController());

  ProductDetailsController productDetailsController =
      Get.put(ProductDetailsController());
  productDetailsController.changeIndex();

  int selectedQuantity = 0;

  Get.bottomSheet(
    Builder(
      builder: (context) {
        var screenSize = MediaQuery.of(context).size;
        var width = screenSize.width;
        var height = screenSize.height;

        return Container(
          padding: EdgeInsets.all(width * 0.04), // Adjusted padding
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Select Quantity",
                    style: TextStyle(
                      fontSize: width * 0.04, // Adjusted font size
                      fontWeight: FontWeight.bold,
                      color: Appcolors.black,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Icon(
                      Icons.close,
                      color: Appcolors.grey,
                      size: width * 0.06,
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.02),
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
              SizedBox(height: height * 0.02),
              Text(
                'Quantity is less than the minimum quantity. Delivery charge applied.',
                style: TextStyle(
                  fontSize: width * 0.03,
                  color: Colors.red,
                ),
              ),
              SizedBox(height: height * 0.02),
              ElevatedButton(
                onPressed: () {
                  if (cartController.isAddedToCart.isTrue) {
                    Get.to(() => const MyCart());
                  } else {
                    if (selectedQuantity == 0) {
                      null;
                    } else {
                      cartController.addToCart(prodId, selectedQuantity);
                      Get.back();
                    }
                  }

                  // if (loginController.checkingIsLoggedIn.value) {
                  //   if (cartController.isAddedToCart.isTrue) {
                  //     Get.to(() => const MyCart());
                  //   } else {
                  //     cartController.addToCart(prodId);
                  //   }
                  // } else {
                  //   if (cartController.isAddedToCart.isTrue) {
                  //     Get.to(() => const MyCart());
                  //   } else {
                  //     if (selectedQuantity == 0) {
                  //       null;
                  //     } else {
                  //       cartController.addHiveCartItems(
                  //         prodId,
                  //         prodName,
                  //         prodPrice,
                  //         selectedQuantity,
                  //         prodImage,
                  //       );
                  //       Get.back();
                  //     }
                  //   }
                  // }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Appcolors.pureWhite,
                  side: BorderSide(
                    color: Appcolors.forestGreen,
                    width: width * 0.005,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Add to Cart',
                  style: TextStyle(
                    color: Appcolors.forestGreen,
                    fontSize: 18,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}
