import 'package:bricksnmix/Custom_Widget/snackbar/failure_snackbar.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/success_snackbar.dart';
import 'package:bricksnmix/domain/wishlistModel.dart';
import 'package:bricksnmix/services/wishlist_services.dart';
import 'package:get/get.dart';

class WishlistController extends GetxController {
  RxBool addWishlistLoading = false.obs;
  RxBool wishlistDataLoading = false.obs;
  var wishlistList = <WishlistModel>[].obs;

  @override
  void onInit() {
    getWishlistProduct();
    super.onInit();
  }

  Future<void> addToWishlist(prodId) async {
    try {
      addWishlistLoading(true);

      String? errorMessage = await WishlistServices.addToWishlist(prodId);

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

  Future<void> getWishlistProduct() async {
    try {
      wishlistDataLoading(true);
      List<WishlistModel> wishlistItems =
          await WishlistServices.getWishlistProducts();

      if (wishlistItems.isNotEmpty) {
        // wishlistItems.sort((a, b) => a.createdAt.compareTo(b.createdAt));
        wishlistList.value = wishlistItems;
      } else {
        wishlistList.clear();
      }
    } catch (e) {
      print(e);
    } finally {
      wishlistDataLoading(false);
    }
  }
}
