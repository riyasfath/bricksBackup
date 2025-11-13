import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/failure_snackbar.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/success_snackbar.dart';
import 'package:bricksnmix/domain/minimumQuantityModel.dart';
import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:bricksnmix/services/wishlist_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductDetailsController extends GetxController {
  final LoginController loginController = Get.find();
  final AccessController accessController = Get.find<AccessController>();

  var cartCount = 1.obs;
  RxBool isLoading = false.obs;
  RxBool isAddToWishlist = false.obs;
  RxBool isDeleteFromWishlist = false.obs;
  var productList = <ProductModel>[].obs;
  var similarProductList = <ProductModel>[].obs;
  RxBool isFavourite = false.obs;
  RxBool isMinimumQuantityLoading = false.obs;
  var minimumQuantityList = <MinimumQuantityModel>[].obs;
  var selectedIndex = (-1).obs;

  final ScrollController scrollController = ScrollController();
  void changeIndex() {
    selectedIndex = (-1).obs;
  }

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
    getSimilarProduct(prodId);
    try {
      isLoading(true);
      List<ProductModel> products = await HomeServices.getSingleProduct(
        prodId,
        accessController,
      );

      if (products.isNotEmpty) {
        productList.value = products;
        print("isPurchased ==> ${productList[0].isPurchased}");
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

      String? errorMessage =
          await WishlistServices.addToWishlist(prodId, accessController);

      if (errorMessage == null) {
        isFavourite.value = !isFavourite.value;
        showCustomSnackbar('Product Saved to your Wishlist');
      } else {
        showFailureSnackbar('Error', errorMessage);
      }
    } catch (e) {
      showFailureSnackbar('Error', 'Failed To Add Product To The Wishlist');
    } finally {
      isAddToWishlist(false);
    }
  }

  Future<void> deleteFromWishlist(int prodId) async {
    try {
      isDeleteFromWishlist(true);

      String? errorMessage =
          await WishlistServices.deleteFromWishlist(prodId, accessController);

      if (errorMessage == null) {
        isFavourite.value = !isFavourite.value;
        showCustomSnackbar('Product Removed from your Wishlist');
      } else {
        showFailureSnackbar('Error', errorMessage);
      }
    } catch (e) {
      showFailureSnackbar(
          'Error', 'Failed To Remove Product From The Wishlist');
    } finally {
      isDeleteFromWishlist(false);
    }
  }

  Future<void> getMinimumQuantity(prodId) async {
    try {
      print("----------- getMinimumQuantity api called ---- $prodId");
      isMinimumQuantityLoading(true);
      List<MinimumQuantityModel> minimumQuantity =
          await HomeServices.getMinimumQuantityDetails(prodId);

      if (minimumQuantity.isNotEmpty) {
        minimumQuantityList.value = minimumQuantity;
        print("minimumQuantityList ==> ${minimumQuantityList.length}");
      }
    } catch (e) {
      print(e);
    } finally {
      isMinimumQuantityLoading(false);
    }
  }

  Future<void> getSimilarProduct(prodId) async {
    try {
      isLoading(true);
      List<ProductModel> products = await HomeServices.getSimilarProduct(
        prodId,
        accessController,
      );

      if (products.isNotEmpty) {
        similarProductList.value = products;
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }
}



// static Future<List<OfferProductModel>> getOfferProducts() async {
//     final dioInstance = dio.Dio();
//     final dio.Response response;
//     final token = await getToken();

//     if (token == null) {
//       final sessionId = await getStoredSessionId();

//       if (sessionId == null) {
//         print("No session id found for this user");
//         return [];
//       }

//       final options = Options(
//         headers: {
//           'Cookie': 'sessionid=$sessionId',
//         },
//       );

//       response = await dioInstance.get(
//         ApiConstants.offerProductsEndpoint,
//         options: options,
//       );
//     } else {
//       final options = Options(
//         headers: {
//           'Authorization': 'JWT $token',
//         },
//       );

//       response = await dioInstance.get(
//         ApiConstants.offerProductsEndpoint,
//         options: options,
//       );
//     }

//     if (response.statusCode == 200) {
//       final jsonResponse = response.data;

//       if (jsonResponse["Status"] == "1") {
//         List<OfferProductModel> specialOfferProducts =
//             (jsonResponse["Data"] as List)
//                 .map((json) => OfferProductModel.fromJson(json))
//                 .toList();

//         return specialOfferProducts;
//       } else {
//         throw Exception('Error: ${jsonResponse["message"]}');
//       }
//     } else {
//       throw Exception('Failed to load products');
//     }
//   }