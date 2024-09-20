import 'package:bricksnmix/Controller/seller/sellerProductController.dart';
import 'package:bricksnmix/Screens/Seller/product_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/seller_product_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddProductController extends GetxController {
  final SellerProductController sellerProductController =
        Get.put(SellerProductController());
  RxBool isLoading = false.obs;
  RxBool addResult = false.obs;

  var selectedCategoryId = Rx<int?>(null);
  var selectedSubCategoryId = Rx<int?>(null);

  void addProduct(
    name,
    description,
    actualPrice,
    price,
    noOfUnits,
    minimumQuantity,
    deliveryCharge,
    // images,
    categoryId,
    subcategoryId,
  ) async {
    try {
      isLoading(true);
      print("---------------------------------- starts------------");
      String? errorMessage = await SellerProductServices.addProduct(
        name,
        description,
        actualPrice,
        price,
        categoryId,
        subcategoryId,
        noOfUnits,
        minimumQuantity,
        deliveryCharge,
        // images,
      );

      if (errorMessage == null) {
        addResult(true);
        Get.snackbar(
          'Success',
          'Product added successfully',
          backgroundColor: Appcolors.darkGreen, // Success color
          colorText: Appcolors.white,
        );
        sellerProductController.fetchProducts();

        Get.offAll(() => const ProductPage());
        //         // Defer the navigation until the current frame is completed
        // WidgetsBinding.instance.addPostFrameCallback((_) {
        //   Get.offAll(() => const ProductPage());
        // });



      } else {
        addResult(false);
        Get.snackbar(
          'Error',
          errorMessage,
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } catch (e) {
      print(e);
      addResult(false);
      Get.snackbar(
        'Error',
        'Failed to add product',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      isLoading(false);
    }
  }
}
