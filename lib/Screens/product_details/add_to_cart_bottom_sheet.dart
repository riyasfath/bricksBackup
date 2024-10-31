import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/LoginController.dart';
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
  LoginController loginController = Get.put(LoginController());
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
              Wrap(
                spacing: width * 0.04,
                runSpacing: height * 0.01,
                children: [10, 20, 30, 40, 50].map((qty) {
                  return Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.04,
                      vertical: height * 0.015,
                    ),
                    decoration: BoxDecoration(
                      color: Appcolors.forestGreen.withOpacity(0.1),
                      border: Border.all(color: Appcolors.forestGreen),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '$qty',
                      style: TextStyle(
                        fontSize: width * 0.045,
                        color: Appcolors.forestGreen,
                      ),
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: height * 0.02),
              Text(
                'Quantity is less than the minimum quantity. Delivery charge applied.',
                style: TextStyle(
                  fontSize: width * 0.03, // Adjusted font size
                  color: Colors.red,
                ),
              ),
              SizedBox(height: height * 0.02),
              ElevatedButton(
                onPressed: () {
                  if (loginController.checkingIsLoggedIn.value) {
                    if (cartController.isAddedToCart.isTrue) {
                      Get.to(() => const MyCart());
                    } else {
                      cartController.addToCart(prodId);
                    }
                  } else {
                    if (cartController.isAddedToCart.isTrue) {
                      Get.to(() => const MyCart());
                    } else {
                      cartController.addHiveCartItems(
                        prodId,
                        prodName,
                        prodPrice,
                        prodQuantity,
                        prodImage,
                      );
                    }
                  }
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
