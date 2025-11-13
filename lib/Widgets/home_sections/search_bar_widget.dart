import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingProductsController.dart';
import 'package:bricksnmix/Controller/searchController.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchBarWidget extends StatefulWidget {
  final Function(String) onSearch;

  const SearchBarWidget({super.key, required this.onSearch});

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;

    return GestureDetector(
      onTap: () {
        Get.to(() => const SearchScreen());
      },
      child: Container(
        width: width * 0.94,
        height: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            width: 1,
            color: Appcolors.grey,
            style: BorderStyle.solid,
          ),
        ),
        child: Center(
          child: TextField(
            onChanged: widget.onSearch,
            enabled: false,
            decoration: InputDecoration(
              hintText: 'Search'.tr,
              hintStyle: TextStyle(
                  fontWeight: FontWeight.w400, color: Appcolors.searchColor),
              prefixIcon: Icon(Icons.search),
              contentPadding: EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 10), // use to search icon and text center align
              border: InputBorder.none,
            ),
          ),
        ),
        // child: Row(
        //   crossAxisAlignment: CrossAxisAlignment.center,
        //   children: [
        //     const Padding(
        //       padding: EdgeInsets.symmetric(horizontal: 8.0),
        //       child: Icon(
        //         Icons.search,
        //         size: 20,
        //         color: Appcolors.grey,
        //       ),
        //     ),
        //     Expanded(
        //       child: TextField(
        //         autofocus: true,
        //         onChanged: widget.onSearch,
        //         enabled: false,
        //         style: const TextStyle(fontSize: 14),
        //         decoration: const InputDecoration(
        //           isCollapsed: true,
        //           contentPadding: EdgeInsets.zero,
        //           hintText: 'Search',
        //           hintStyle: TextStyle(fontSize: 14, color: Appcolors.grey),
        //           border: InputBorder.none,
        //         ),
        //       ),
        //     ),
        //   ],
        // ),
      ),
    );
  }
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final HomeSearchController searchController = Get.put(HomeSearchController());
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

    String SERVER_URL = ApiConfig.baseUrl;
    return Scaffold(
      appBar: AppBar(
        title: Container(
          width: width * 0.85,
          height: height * 0.05,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              width: 1,
              color: Appcolors.grey,
              style: BorderStyle.solid,
            ),
          ),
          child: TextField(
            autofocus: true,
            onChanged: (query) {
              searchController.searchProducts(query);
            },
            decoration: InputDecoration(
              hintText: 'Search'.tr,
              hintStyle: TextStyle(
                  fontWeight: FontWeight.w400, color: Appcolors.searchColor),
              prefixIcon: Icon(Icons.search),
              contentPadding:
                  EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              border: InputBorder.none,
            ),
          ),
        ),
      ),
      body: Obx(() {
        if (searchController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (searchController.products.isEmpty) {
          return Center(child: Text('No products found'.tr));
        } else {
          return ListView.builder(
            itemCount: searchController.products.length,
            itemBuilder: (context, index) {
              final product = searchController.products[index];
              return ListTile(
                leading: SizedBox(
                  height: height * 0.06, // Reduced height
                  width: width * 0.12,
                  child: product.productImages.isNotEmpty &&
                          Uri.tryParse(product.productImages[0].imageUrl)
                                  ?.isAbsolute ==
                              true
                      ? Image.network(
                          product.productImages[0].imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Image.asset(Assets.noImageAvailable),
                        )
                      : Image.asset(
                          Assets.noImageAvailable,
                        ),
                ),
                title: Text(
                  product.name,
                  style: TextStyle(
                    color: Appcolors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: width * 0.035,
                  ),
                ),
                subtitle: Text(
                  'Price: ${product.price.toString()}'.tr,
                  style: TextStyle(
                    fontSize: width * 0.03,
                  ),
                ),
                onTap: () {
                  productDetailsController.getSingleProduct(product.id);
                  ratingController.getReviews(product.id);
                  productDetailsController.getSimilarProduct(product.id);
                  trendingproductscontroller.getAllProducts();
                  Get.to(() => ProductDetailsPage(prodId: product.id));
                },
              );
            },
          );
        }
      }),
    );
  }
}
