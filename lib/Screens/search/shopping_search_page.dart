import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingProductsController.dart';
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
  Trendingproductscontroller trendingproductscontroller =
      Get.put(Trendingproductscontroller());

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Scaffold(
      appBar: AppBar(
          title: SizedBox(
        width: width * 0.77,
        height: height * 0.05,
        child: TextFormField(
          autofocus: true,
          onChanged: (query) {
            shoppingsearchController.searchShoppingCategories(query);
          },
          decoration: InputDecoration(
            hintText: 'Search '.tr,
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Appcolors.pureWhite,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Appcolors.grey,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(
                color: Appcolors.grey,
                width: 1,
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
          return Center(child: Text('No products found'.tr));
        } else {
          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 5.0),
            itemCount: shoppingsearchController.categories.length,
            itemBuilder: (context, index) {
              final product = shoppingsearchController.categories[index];
              return Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8.0, vertical: 5.0),
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Appcolors.white),
                  ),
                  child: InkWell(
                    onTap: () {
                      productDetailsController.getSingleProduct(product.id);
                      ratingController.getReviews(product.id);
                      productDetailsController.getSimilarProduct(product.id);
                      trendingproductscontroller.getAllProducts();
                      Get.to(() => ProductDetailsPage(prodId: product.id));
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0),
                          child: Text(
                            product.name,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Appcolors.black,
                            ),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(right: 16.0),
                          child: Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                          ),
                        ),
                      ],
                    ),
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
