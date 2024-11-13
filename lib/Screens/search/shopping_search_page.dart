import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/searchShoppingController.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ShoppingSerachPage extends StatefulWidget {
  const ShoppingSerachPage({super.key});

  @override
  State<ShoppingSerachPage> createState() => _ShoppingSerachPageState();
}

class _ShoppingSerachPageState extends State<ShoppingSerachPage> {
  final SearchShoppingController shoppingsearchController =
      Get.put(SearchShoppingController());

  ProductDetailsController productDetailsController =
      Get.put(ProductDetailsController());
  final RatingController ratingController = Get.put(RatingController());

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;

    return Scaffold(
      appBar: AppBar(
          title: SizedBox(
        width: width * 0.76,
        child: TextFormField(
          autofocus: true,
          onChanged: (query) {
            shoppingsearchController.searchShoppingCategories(query);
          },
          decoration: InputDecoration(
            hintText: 'Search for products',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Appcolors.filltextfield,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(
                color: Appcolors.grey,
                width: 1.5,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(
                color: Appcolors.grey,
                width: 2.0,
              ),
            ),
          ),
        ),
      )),
      body: Obx(() {
        if (shoppingsearchController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (shoppingsearchController.categories.isEmpty) {
          return const Center(child: Text('No products found'));
        } else {
          return ListView.builder(
            itemCount: shoppingsearchController.categories.length,
            itemBuilder: (context, index) {
              final product = shoppingsearchController.categories[index];
              return Padding(
                padding: const EdgeInsets.all(10.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Appcolors.white),
                  ),
                  child: ListTile(
                    title: Text(product.name),
                    onTap: () {
                      productDetailsController.getSingleProduct(product.id);
                      ratingController.getReviews(product.id);
                      Get.to(() => ProductDetailsPage(prodId: product.id));
                    },
                  ),
                ),
              );
            },
          );
        }
      }),
    );
  }
}
