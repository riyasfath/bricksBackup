import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/failure_snackbar.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/success_snackbar.dart';
import 'package:bricksnmix/domain/Hive/cart_item.dart';
import 'package:bricksnmix/domain/Hive/cartcount_items.dart';
import 'package:bricksnmix/domain/cartmodel.dart';
import 'package:bricksnmix/services/cart_services.dart';
import 'package:bricksnmix/services/hive_cart_services.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

class CartController extends GetxController {
  final LoginController loginController = Get.find();
  final AccessController accessController = Get.find<AccessController>();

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
  var hiveCartCount = 0.obs;

  late Box<CartCountItems> cartBox;

  bool get http => true;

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
    Future.microtask(() => getCartProduct());
    cartBox = Hive.box<CartCountItems>('cartCountBox');
    loadCartCount();
    getCartProduct();
    super.onInit();
  }

  void loadCartCount() async {
    final cartItem = cartBox.get('cartCountKey');
    hiveCartCount.value = cartItem?.cartCount ?? 0;
  }

  void addCartCount() async {
    hiveCartCount.value += 1;

    await cartBox.put(
      'cartCountKey',
      CartCountItems(cartCount: hiveCartCount.value),
    );
  }

  void makeCartCountZero() async {
    hiveCartCount.value = 0;
    await cartBox.put(
      'cartCountKey',
      CartCountItems(cartCount: hiveCartCount.value),
    );
  }

  void removeCartCount() async {
    hiveCartCount.value =
        (hiveCartCount.value > 0) ? hiveCartCount.value - 1 : 0;

    await cartBox.put(
      'cartCountKey',
      CartCountItems(cartCount: hiveCartCount.value),
    );
  }

  void updateCartCount(int newCount) async {
    hiveCartCount.value = newCount;

    await cartBox.put(
      'cartCountKey',
      CartCountItems(cartCount: newCount),
    );
  }

  Future<void> addToCart(prodId, selectedQuantity) async {
    try {
      isLoading(true);

      String? errorMessage = await CartServices.addToCart(
        prodId,
        selectedQuantity,
        accessController,
      );

      if (errorMessage == null) {
        addCartCount();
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
      List<CartModel> cartItems = await CartServices.getCart(accessController);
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
    try {
      var result = await CartServices.deleteFromCart(
        productId,
        accessController,
      );

      if (result == null) {
        removeCartCount();
        showCustomSnackbar('Item removed from cart');
        decreaseCartCount();
        getCartProduct();
      } else {
        showFailureSnackbar('Error', 'failed to Delete');
      }
    } catch (e) {
      showFailureSnackbar('Error', 'failed to Delete');
    }
  }

  Future<void> updateCartQuantity(int productId, int newQuantity) async {
    try {
      var result = await CartServices.updateCart(
        productId,
        newQuantity,
        accessController,
      );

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
    try {
      cartDataLoading(true);
      List<CartItem> cartItems = await HiveCartServices.getAllCartItems();

      if (cartItems.isNotEmpty) {
        cartItems.sort((a, b) => a.createdAt.compareTo(b.createdAt));
        hiveCartList.value = cartItems;
      } else {
        hiveCartList.clear();
      }
    } catch (e) {
      print(e);
    } finally {
      cartDataLoading(false);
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
        getAllHiveCartItems();
      } else {
        showFailureSnackbar('Error', 'failed to Delete');
      }
    } catch (e) {
      showFailureSnackbar('Error', 'failed to Delete');
    }
  }

  double get totalCartAmount {
    double total = 0.0;
    for (var item in cartList) {
      total += item.totalPrice;
    }
    return total;
  }

  /// Total quantity of all items in cart
  int get totalCartQuantity {
    int totalQty = 0;
    for (var item in cartList) {
      totalQty += item.quantity;
    }
    return totalQty;
  }

  /// Subtotal: sum of product price * quantity
  double get subtotalAmount {
    double subtotal = 0;
    for (var item in cartList) {
      subtotal += item.totalPrice; // ensure totalPrice = unitPrice * quantity
    }
    return subtotal;
  }

  double get totalTaxAmount {
    double totalTax = 0.0;
    for (var item in cartList) {
      totalTax += item.totalTax;
    }
    return totalTax;
  }

  /// Total delivery charges (sum of charges for items that are below free shipping limit)
  double get totalDeliveryCharges {
    double totalCharge = 0;
    for (var item in cartList) {
      if (item.quantity < item.minOrderQuantity) {
        totalCharge += item.deliveryCharge;
      }
    }
    return totalCharge;
  }

  /// Total payable amount
  double get totalPayable {
    return subtotalAmount + totalDeliveryCharges;
  }
}
