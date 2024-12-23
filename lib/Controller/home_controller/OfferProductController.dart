import 'package:bricksnmix/domain/offerProductModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OfferProductController extends GetxController {
  RxBool isLoading = false.obs;
  var productList = <OfferProductModel>[].obs;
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
    try {
      isLoading(true);
      List<OfferProductModel> products = await HomeServices.getOfferProducts();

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
