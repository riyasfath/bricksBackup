import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TodaySpecialOfferController extends GetxController {
  RxBool isLoading = false.obs;
  var productList = <ProductModel>[].obs;
  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    getAllProducts();
    super.onInit();
  }

  void scrollToRight() {
    scrollController.animateTo(
      scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void getAllProducts() async {
    print(
        "------------------------- api call started -------------------------");
    try {
      isLoading(true);
      List<ProductModel> products = await HomeServices.getOfferProducts();

      if (products != null && products.isNotEmpty) {
        productList.value = products;

      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }
}
