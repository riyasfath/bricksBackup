import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Trendingproductscontroller extends GetxController {
  final ScrollController scrollController = ScrollController();
  RxBool isLoading = false.obs;
  var productList = <ProductModel>[].obs;
  final LoginController loginController = Get.find();
  final AccessController accessController = Get.find<AccessController>();

  void scrollToRight() {
    scrollController.animateTo(
      scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void onInit() {
    getAllProducts();
    super.onInit();
  }

  void getAllProducts() async {
    try {
      isLoading(true);
      final products = await HomeServices.getTrendingProducts(accessController);
      if (products.isNotEmpty) {
        productList.assignAll(products);
      }
    } catch (e) {
      print("Error fetching products: $e");
    } finally {
      isLoading(false); // Ends the loading state
    }
  }
}
