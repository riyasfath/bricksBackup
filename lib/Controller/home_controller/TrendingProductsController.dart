import 'package:bricksnmix/Controller/LoginController.dart';
import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Trendingproductscontroller extends GetxController {
  final ScrollController scrollController = ScrollController();
  RxBool isLoading = false.obs;
  var productList = <ProductModel>[].obs;
  final LoginController loginController = Get.find();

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
    print("get all products api clled kjkfjdkf>>. ");
    try {
      isLoading(true);
      List<ProductModel> products =
          await HomeServices.getTrendingProducts(loginController);

      if (products.isNotEmpty) {
        productList.value = products;
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }
}
