import 'package:bricksnmix/domain/sellerProductModel.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/services/seller_product_services.dart';
import 'package:get/get.dart';
import 'dart:io';

class SellerProductController extends GetxController {
  var products = <SellerProductModel>[].obs;
  var productDetails = Rx<SellerProductModel?>(null);
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  // Fetch all products
  Future<void> fetchProducts() async {
    try {
      isLoading(true);
      List<SellerProductModel> fetchedProducts =
          await SellerProductServices.getProducts();

      if (fetchedProducts.isEmpty) {
        print("empty product");
      }

      products.assignAll(fetchedProducts);
    } catch (e) {
      print('Error fetching products: $e');
    } finally {
      isLoading(false);
    }
  }

  // Delete a product by ID
  Future<void> deleteProduct(int productId) async {
    final token = await getToken();

    if (token == null) {
      print('No token found');
      return;
    }
    try {
      var result = await SellerProductServices.deleteProductById(productId);

      if (result == null) {
        Get.snackbar(
          'Success',
          'Product Deleted Successfully',
          backgroundColor: Appcolors.forestGreen,
          colorText: Appcolors.white,
        );
        fetchProducts();
      } else {
        Get.snackbar(
          'Error',
          'Failed to delete',
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to delete',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    }
  }

  // Update a product by ID
  Future<void> updateProduct(
    int productId,
    String name,
    String description,
    int actualPrice,
    int price,
    int categoryId,
    int subcategoryId,
    int noOfUnits,
    int minimumQuantity,
    int deliveryCharge,
    List<File> images,
  ) async {
    isLoading(true);

    String? result = await SellerProductServices.updateProduct(
      productId,
      name,
      description,
      actualPrice,
      price,
      categoryId,
      subcategoryId,
      noOfUnits,
      minimumQuantity,
      deliveryCharge,
      images,
    );

    if (result == null) {
      Get.snackbar(
        'Success',
        'Product updated successfully',
        backgroundColor: Appcolors.forestGreen,
        colorText: Appcolors.white,
      );
      fetchProducts();
    } else {
      Get.snackbar(
        'Error',
        result,
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    }

    isLoading(false);
  }
}
