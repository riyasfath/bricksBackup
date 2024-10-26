import 'package:bricksnmix/Custom_Widget/snackbar/failure_snackbar.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/success_snackbar.dart';
import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:bricksnmix/services/wishlist_services.dart';
import 'package:get/get.dart';

class ProductDetailsController extends GetxController {
  var cartCount = 1.obs;
  RxBool isLoading = false.obs;
  RxBool isAddToWishlist = false.obs;
  var productList = <ProductModel>[].obs;
  RxBool isFavourite = false.obs;

  // void changeStatus() {
  //   isFavourite.value = !isFavourite.value;
  // }

  void increaseCount() {
    cartCount++;
  }

  void decreaseCount() {
    cartCount > 1 ? cartCount-- : null;
  }

  Future<void> getSingleProduct(prodId) async {
    try {
      isLoading(true);
      List<ProductModel> products = await HomeServices.getSingleProduct(prodId);

      if (products.isNotEmpty) {
        productList.value = products;
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }

  Future<void> addToWishlist(prodId) async {
    try {
      isAddToWishlist(true);

      String? errorMessage = await WishlistServices.addToWishlist(prodId);

      if (errorMessage == null) {
        isFavourite.value = !isFavourite.value;
        // showCustomSnackbar('Item Added to Wishlist');
      } else {
        showFailureSnackbar('Error', errorMessage);
      }
    } catch (e) {
      showFailureSnackbar('Error', 'Failed To Add Product To The Cart');
    } finally {
      isAddToWishlist(false);
    }
  }
}
