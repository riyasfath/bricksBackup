import 'package:bricksnmix/Controller/LoginController.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/failure_snackbar.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/success_snackbar.dart';
import 'package:bricksnmix/domain/Hive/cart_item.dart';
import 'package:bricksnmix/domain/cartModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/services/cart_services.dart';
import 'package:bricksnmix/services/hive_cart_services.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  final LoginController loginController = Get.find();

  RxBool currentStatus = false.obs;
  RxBool isLoading = false.obs;
  RxBool cartDataLoading = false.obs;
  var cartCount = 1.obs;
  var cartList = <CartModel>[].obs;
  var hiveCartList = <CartItem>[].obs;
  var quantity = 5.obs;
  var totalStock = 50.obs;
  RxInt updatedQuantity = 0.obs;
  RxInt cartLength = 0.obs;
  var isAddedToCart = false.obs;

  // cartItems.sort((a, b) => a.productId.compareTo(b.productId));
  // cartItems.sort((a, b) => b.addedAt.compareTo(a.addedAt));

  get http => true;

  final CartServices _cartService = CartServices();

  void addedToCartChange() {
    isAddedToCart(false);
  }

  void clearCart() {
    cartList.clear();
  }

  void increaseCartCount() {
    loginController.cartCount++;
  }

  void decreaseCartCount() {
    if (cartCount > 0) loginController.cartCount--;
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
    loginController.checkingIsLoggedIn.isTrue
        ? getCartProduct()
        : getAllHiveCartItems();
    // getAllHiveCartItems();
    super.onInit();
  }

  Future<void> addToCart(prodId) async {
    try {
      isLoading(true);

      String? errorMessage = await CartServices.addToCart(prodId);

      if (errorMessage == null) {
        showCustomSnackbar('Item Added to Cart');
        isAddedToCart.value = true;
        increaseCartCount();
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
      if (cartItems.isNotEmpty) {
        cartItems.sort((a, b) => a.createdAt.compareTo(b.createdAt));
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
        decreaseCartCount();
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
      // int index = cartList.indexWhere((item) => item.productId == productId);
      // if (index != -1) {
      //   cartList[index].quantity = newQuantity; // Update quantity locally
      //   print('Updated local cart item: ${cartList[index]}');
      //   update(); // Notify listeners to update UI
      // }

      var result = await CartServices.updateCart(productId, newQuantity);

      if (result == null) {
        showCustomSnackbar('Item quantity increased');
        cartList[0].quantity = newQuantity;

        await getCartProduct();
        cartList.refresh();
      } else {
        showFailureSnackbar('Error', result);
      }
    } catch (e) {
      showFailureSnackbar('Error', 'Failed to Update Quantity');
    }
  }

  void goToCart() {}

  // --------- HIVE -------

  void getAllHiveCartItems() async {
    print("----- getAllHiveCartItems function called -----");
    try {
      cartDataLoading(true);
      List<CartItem> cartItems = await HiveCartServices.getAllCartItems();

      print("length ==> ${cartItems.length}");

      if (cartItems.isNotEmpty) {
        cartItems.sort((a, b) => a.createdAt.compareTo(b.createdAt));
        hiveCartList.value = cartItems;
        print(hiveCartList);
      } else {
        hiveCartList.clear();
      }
      // update();
    } catch (e) {
      print(e);
    } finally {
      cartDataLoading(false);
      update();
    }
  }

  Future<void> addHiveCartItems(
    int productId,
    String productName,
    double productPrice,
    int quantity,
    String productImages,
  ) async {
    try {
      isLoading(true);

      final newCartItem = CartItem(
        productId: productId,
        productName: productName,
        totalPrice: productPrice,
        quantity: quantity,
        productImages: productImages,
      );

      String? errorMessage = await HiveCartServices.saveCartItems(newCartItem);

      if (errorMessage == null) {
        showCustomSnackbar('Item Added to Cart');
        isAddedToCart.value = true;
        increaseCartCount();
        getAllHiveCartItems();
      } else {
        showFailureSnackbar('Error', errorMessage);
      }
    } catch (e) {
      showFailureSnackbar('Error', 'Failed To Add Product To The Cart');
    } finally {
      isLoading(false);
    }
  }

  Future<void> updateHiveCartQuantity(int productId, int newQuantity) async {
    try {
      var result =
          await HiveCartServices.updateHiveCart(productId, newQuantity);

      if (result == null) {
        showCustomSnackbar('Item quantity increased');

        getAllHiveCartItems();
        cartList.refresh();
      } else {
        showFailureSnackbar('Error', result);
      }
    } catch (e) {
      showFailureSnackbar('Error', 'Failed to Update Quantity');
    }
  }

  Future<void> deleteHiveCart(int productId) async {
    try {
      var result = await HiveCartServices.deleteFromHiveCart(productId);

      if (result == null) {
        showCustomSnackbar('Item removed from cart');
        decreaseCartCount();
        update();
        getAllHiveCartItems();
      } else {
        showFailureSnackbar('Error', 'failed to Delete');
      }
    } catch (e) {
      showFailureSnackbar('Error', 'failed to Delete');
    }
  }
}
