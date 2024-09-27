import 'dart:convert';

import 'package:bricksnmix/domain/cartModel.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/services/cart_services.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  RxBool currentStatus = false.obs;
  RxBool isLoading = false.obs;
  RxBool cartDataLoading = false.obs;
  var cartCount = 1.obs;
  var cartList = <CartModel>[].obs;
  var quantity = 5.obs;
  var totalStock = 50.obs;

  get http => true;

  final CartServices _cartService = CartServices();

  void clearCart() {
    cartList.clear();
  }

  void changeStatus() {
    currentStatus.value = !currentStatus.value;
  }

  void increaseCount() {
    cartCount++;
  }

  void decreaseCount() {
    cartCount > 1 ? cartCount-- : null;
  }

  @override
  void onInit() {
    getCartProduct();
    super.onInit();
  }

  Future<void> addToCart(prodId) async {
    try {
      isLoading(true);

      String? errorMessage = await CartServices.addToCart(prodId);

      if (errorMessage == null) {
        Get.snackbar(
          'Success',
          '1 Product Added to Cart Successfully',
          backgroundColor: Appcolors.forestGreen,
          colorText: Appcolors.white,
        );
        getCartProduct();
      } else {
        Get.snackbar(
          'Error',
          errorMessage,
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed To Add Product To The Cart',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      isLoading(false);
    }
  }

  Future<void> getCartProduct() async {
    try {
      cartDataLoading(true);
      List<CartModel> cartItems = await CartServices.getCart();
      if (cartItems != null && cartItems.isNotEmpty) {
        cartList.value = cartItems;
      }
    } catch (e) {
      print(e);
    } finally {
      cartDataLoading(false);
    }
  }

  Future<void> deleteCart(productId) async {
    final token = await getToken();

    if (token == null) {
      print('No token found');
      return;
    }

    try {
      var result = await CartServices.deleteFromCart(productId);

      if (result == null) {
        Get.snackbar(
          'Success',
          'Product Deleted Successfully',
          backgroundColor: Appcolors.forestGreen,
          colorText: Appcolors.white,
        );
        getCartProduct();
      } else {
        Get.snackbar(
          'Error',
          'Failed to Delete',
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'failed to Delete',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    }
  }

  Future<void> updateCartQuantity(int productId, int newQuantity) async {
    print("new quantity ==> $newQuantity");
    print("productId ==> $productId");

    final token = await getToken();

    if (token == null) {
      print('No token found');
      return;
    }

    try {
      var result = await CartServices.updateCart(productId, newQuantity);

      if (result == null) {
        Get.snackbar(
          'Success',
          'Quantity Increased Successfully',
          backgroundColor: Appcolors.forestGreen,
          colorText: Appcolors.white,
        );
        getCartProduct();
      } else {
        Get.snackbar(
          'Error',
          'Failed to Increase Quantity',
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to Update Quantity',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    }
  }
}
