import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Bulkdealscontroller extends GetxController {
  final ScrollController scrollController = ScrollController();
  RxBool isLoading = false.obs;

  void scrollToRight() {
    scrollController.animateTo(
      scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
}
