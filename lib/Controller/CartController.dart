import 'dart:convert';

import 'package:bricksnmix/Custom_Widget/snackbar/failure_snackbar.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/success_snackbar.dart';
import 'package:bricksnmix/domain/cartModel.dart';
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
        showCustomSnackbar('Item Added to Cart');
        getCartProduct();
      } else {
        showFailureSnackbar('Error', errorMessage);
      }
    } catch (e) {
      showFailureSnackbar('Error', 'Failed To Add Product To The Cart');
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
      } else {
        cartList.clear();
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
        showCustomSnackbar('Item removed from cart');
        update();
        getCartProduct();
      } else {
        showFailureSnackbar('Error', 'failed to Delete');
      }
    } catch (e) {
      showFailureSnackbar('Error', 'failed to Delete');
    }
  }

  Future<void> updateCartQuantity(int productId, int newQuantity) async {
    final token = await getToken();

    if (token == null) {
      print('No token found');
      return;
    }

    try {
      var result = await CartServices.updateCart(productId, newQuantity);

      if (result == null) {
        showCustomSnackbar('Item quantity increased');
        update();
        getCartProduct();
      } else {
        showFailureSnackbar('Error', result);
      }
    } catch (e) {
      showFailureSnackbar('Error', 'Failed to Update Quantity');
    }
  }
}
