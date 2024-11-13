import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/serachCategoryController.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategorySearchPage extends StatefulWidget {
  const CategorySearchPage({super.key});

  @override
  State<CategorySearchPage> createState() => _CategorySearchPageState();
}

class _CategorySearchPageState extends State<CategorySearchPage> {
  final CategorySearchController categorysearchController =
      Get.put(CategorySearchController());

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());
    final RatingController ratingController = Get.put(RatingController());

    String SERVER_URL = ApiConfig.baseUrl;
    return Scaffold(
      appBar: AppBar(
          title: SizedBox(
        width: width * 0.76,
        child: TextFormField(
          autofocus: true,
          onChanged: (query) {
            categorysearchController.searchCategories(query);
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
        if (categorysearchController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (categorysearchController.categories.isEmpty) {
          return const Center(child: Text('No products found'));
        } else {
          return ListView.builder(
            itemCount: categorysearchController.categories.length,
            itemBuilder: (context, index) {
              final product = categorysearchController.categories[index];
              return Padding(
                padding: const EdgeInsets.all(10.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Appcolors.white),
                  ),
                  child: ListTile(
                    title: Text(product.name),
                    trailing: const Icon(Icons.arrow_forward_ios),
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
