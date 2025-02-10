import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TopRatedController extends GetxController {
  RxBool isLoading = false.obs;
  var productList = <ProductModel>[].obs;
  final LoginController loginController = Get.find();

  @override
  void onInit() {
    getAllProducts();
    super.onInit();
  }

  void getAllProducts() async {
    try {
      isLoading(true);
      final products = await HomeServices.getTopRatedProducts(loginController);
      if (products.isNotEmpty) {
        productList.assignAll(products);
      }
    } catch (e) {
      print("Error fetching products: $e");
    } finally {
      isLoading(false);
    }
  }
}
