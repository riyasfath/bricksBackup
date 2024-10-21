import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/WishlistController.dart';
import 'package:bricksnmix/domain/cartModel.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showDeleteBottomSheet(BuildContext context, CartModel cartItem) {
  String SERVER_URL = ApiConfig.baseUrl;
  var screenSize = MediaQuery.of(context).size;
  var width = screenSize.width;
  var height = screenSize.height;
  Get.lazyPut(() => CartController());
  Get.lazyPut(() => WishlistController());

  final CartController cartController = Get.find<CartController>();
  final WishlistController wishlistController = Get.find<WishlistController>();
  showModalBottomSheet<void>(
    context: context,
    builder: (BuildContext context) {
      return Container(
        height: height * 0.3,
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
                    "DELETE PRODUCT FROM CART",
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
                      height: double.infinity,
                      width: width * 0.35,
                      child: cartItem.productImages != null &&
                              Uri.tryParse(cartItem.productImages!)
                                      ?.isAbsolute ==
                                  false
                          ? Image.network(
                              '$SERVER_URL${cartItem.productImages}',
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
                          : Image.asset(
                              Assets.noImageAvailable,
                              height: 100,
                              width: 100,
                              fit: BoxFit.fill,
                            ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          cartItem.productName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        SizedBox(
                          height: height * 0.01,
                        ),
                        Text(
                          "💲${cartItem.totalPrice.toStringAsFixed(2)}",
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: height * 0.01,
              ),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () async {
                      Get.back();
                      await Future.delayed(const Duration(milliseconds: 200));
                      await cartController.deleteCart(cartItem.productId);
                      Get.back();
                    },
                    child: Container(
                      height: height * 0.052,
                      width: width * 0.43,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(color: Appcolors.black),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(Icons.close),
                          Text(
                            "Delete",
                            style: TextStyle(
                              color: Appcolors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      await Future.delayed(const Duration(milliseconds: 200));
                      wishlistController.addToWishlist(cartItem.productId);
                      Get.back();
                    },
                    child: Container(
                      height: height * 0.052,
                      width: width * 0.43,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          color: Appcolors.forestGreen,),
                      child: const Center(
                        child: Text(
                          "MOVE TO WISHLIST",
                          style: TextStyle(
                            color: Appcolors.pureWhite,
                            fontWeight: FontWeight.bold,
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
      );
    },
  );
}
