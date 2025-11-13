import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/failure_snackbar.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/success_snackbar.dart';
import 'package:bricksnmix/domain/Hive/wishlist_item.dart';
import 'package:bricksnmix/domain/wishlistModel.dart';
import 'package:bricksnmix/services/hive_wishlist_services.dart';
import 'package:bricksnmix/services/wishlist_services.dart';
import 'package:get/get.dart';

class WishlistController extends GetxController {
  final LoginController loginController = Get.find();
  final CartController cartController = Get.find();
  final AccessController accessController = Get.find<AccessController>();
  RxBool addWishlistLoading = false.obs;
  RxBool wishlistDataLoading = false.obs;
  var wishlistList = <WishlistModel>[].obs;
  var hiveWishlistList = <WishlistItems>[].obs;
  var wishlistTotalPrice = 0.0.obs;

  @override
  void onInit() {
    getWishlistProduct();
    super.onInit();
  }

  Future<void> addToWishlistFromCart(prodId) async {
    try {
      addWishlistLoading(true);

      String? errorMessage = await WishlistServices.addToWishlistFromCart(
        prodId,
        accessController,
      );

      if (errorMessage == null) {
        showCustomSnackbar('Item Added to Wishlist');
        cartController.removeCartCount();
      } else {
        showFailureSnackbar('Error', errorMessage);
      }
    } catch (e) {
      showFailureSnackbar('Error', 'Failed To Add Product To The Cart');
    } finally {
      addWishlistLoading(false);
    }
  }

  Future<void> getWishlistProduct() async {
    try {
      wishlistDataLoading(true);
      Map<String, dynamic> wishlistData =
          await WishlistServices.getWishlistProducts(accessController);
      double totalPrice = wishlistData["total_price"];
      List<WishlistModel> wishlistItems = wishlistData["items"];

      if (wishlistItems.isNotEmpty) {
        wishlistList.value = wishlistItems;
        wishlistTotalPrice.value = totalPrice;
      } else {
        wishlistList.clear();
      }
    } catch (e) {
      print(e);
    } finally {
      wishlistDataLoading(false);
    }
  }

  Future<void> deleteWishlist(productId) async {
    try {
      var result = await WishlistServices.deleteFromWishlist(
        productId,
        accessController,
      );

      if (result == null) {
        showCustomSnackbar('Item removed from wishlist');
        update();
        getWishlistProduct();
      } else {
        showFailureSnackbar('Error', 'failed to Delete');
      }
    } catch (e) {
      showFailureSnackbar('Error', 'failed to Delete');
    }
  }

  Future<void> addToWishlist(prodId) async {
    try {
      addWishlistLoading(true);

      String? errorMessage =
          await WishlistServices.addToWishlist(prodId, accessController);

      if (errorMessage == null) {
        showCustomSnackbar('Item Added to Wishlist');
      } else {
        showFailureSnackbar('Error', errorMessage);
      }
    } catch (e) {
      showFailureSnackbar('Error', 'Failed To Add Product To The Cart');
    } finally {
      addWishlistLoading(false);
    }
  }

  // ---- WISHLIST -----

  void getAllHiveWishlistItems() async {
    try {
      wishlistDataLoading(true);
      List<WishlistItems> wishlistItems =
          await HiveWishlistServices.getAllWishlistItems();

      if (wishlistItems.isNotEmpty) {
        wishlistItems.sort((a, b) => a.createdAt.compareTo(b.createdAt));
        hiveWishlistList.value = wishlistItems;
      } else {
        hiveWishlistList.clear();
      }
      update();
    } catch (e) {
      print(e);
    } finally {
      wishlistDataLoading(false);
    }
  }

  Future<void> addHiveWishlistItems(
    int productId,
    String productName,
    double productPrice,
    int quantity,
    String productImages,
  ) async {
    try {
      addWishlistLoading(true);

      final newWishlistItem = WishlistItems(
        productId: productId,
        productName: productName,
        pricePerItem: productPrice,
        quantity: quantity,
        productImages: productImages,
      );

      String? errorMessage =
          await HiveWishlistServices.saveWishlistItems(newWishlistItem);

      if (errorMessage == null) {
        showCustomSnackbar('Item Added to Wishlist');
        cartController.deleteHiveCart(productId);
      } else {
        showFailureSnackbar('Error', errorMessage);
      }
    } catch (e) {
      showFailureSnackbar('Error', 'Failed To Add Product To The Wishlist');
    } finally {
      addWishlistLoading(false);
    }
  }

  Future<void> deleteHiveWishlist(int productId) async {
    try {
      var result = await HiveWishlistServices.deleteFromHiveWishlist(productId);

      if (result == null) {
        showCustomSnackbar('Item removed from cart');
        update();
        getAllHiveWishlistItems();
      } else {
        showFailureSnackbar('Error', 'failed to Delete');
      }
    } catch (e) {
      showFailureSnackbar('Error', 'failed to Delete');
    }
  }
}
