import 'package:bricksnmix/domain/offerProductModel.dart';
import 'package:bricksnmix/domain/offerProductSearchModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:bricksnmix/services/search_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OfferProductController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool searchLoading = false.obs;
  var productList = <OfferProductModel>[].obs;
  var SearchProductList = <OfferProductSearchModel>[].obs;
  final ScrollController scrollController = ScrollController();
  var errorMessage = ''.obs;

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

  Future<void> searchOfferProduct(String query) async {
    if (query.isEmpty) {
      SearchProductList.clear();
      return;
    }
    try {
      final response = await SearchService.searchOfferProduct(query);
      SearchProductList.value = response;
      errorMessage.value = '';
    } catch (error) {
      errorMessage.value = 'Failed to fetch categories: $error';
    } finally {
      isLoading.value = false;
    }
  }
}
