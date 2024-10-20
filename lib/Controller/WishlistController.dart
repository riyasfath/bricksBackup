import 'package:bricksnmix/Custom_Widget/snackbar/failure_snackbar.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/success_snackbar.dart';
import 'package:bricksnmix/services/wishlist_services.dart';
import 'package:get/get.dart';

class WishlistController extends GetxController {
  RxBool addWishlistLoading = false.obs;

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
}
