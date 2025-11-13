import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/services/subcategory_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductController extends GetxController {
  var productList = <ProductModel>[].obs;
  var isLoading = true.obs;
  final LoginController loginController = Get.find<LoginController>();
  final ScrollController scrollController = ScrollController();
  final AccessController accessController = Get.find<AccessController>();

  @override
  void onInit() {
    fetchProducts();
    super.onInit();
  }

  Future<void> fetchProducts() async {
    try {
      isLoading(true);
      var products = await ProductService.getProductsList(accessController);
      if (products.isNotEmpty) {
        productList.assignAll(products);
      } else {
        print("No products found");
      }
    } catch (e) {
      print("Error fetching products: $e");
    } finally {
      isLoading(false);
    }
  }
}
