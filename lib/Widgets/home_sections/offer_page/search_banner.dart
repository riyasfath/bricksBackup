import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/home_controller/OfferProductController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingProductsController.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BannerSearchPage extends StatefulWidget {
  const BannerSearchPage({super.key});

  @override
  State<BannerSearchPage> createState() => _BannerSearchPageState();
}

class _BannerSearchPageState extends State<BannerSearchPage> {
  final OfferProductController offerProductController =
      Get.put(OfferProductController());

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());
    final RatingController ratingController = Get.put(RatingController());
    Trendingproductscontroller trendingproductscontroller =
        Get.put(Trendingproductscontroller());

    String SERVER_URL = ApiConfig.baseUrl;
    return Scaffold(
      appBar: AppBar(
          title: SizedBox(
        width: width * 0.77,
        height: height * 0.05,
        child: TextFormField(
          autofocus: true,
          onChanged: (query) {
            offerProductController.searchOfferProduct(query);
          },
          decoration: InputDecoration(
            hintText: 'Search for products',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Appcolors.pureWhite,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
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
        if (offerProductController.searchLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (offerProductController.SearchProductList.isEmpty) {
          return const Center(child: Text('No products found'));
        } else {
          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 5.0),
            itemCount: offerProductController.SearchProductList.length,
            itemBuilder: (context, index) {
              final product = offerProductController.SearchProductList[index];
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
                      productDetailsController
                          .getSingleProduct(product.product[index].id);
                      ratingController.getReviews(product.product[index].id);
                      productDetailsController
                          .getSimilarProduct(product.product[index].id);
                      trendingproductscontroller.getAllProducts();
                      Get.to(() => ProductDetailsPage(
                          prodId: product.product[index].id));
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 2,
                        bottom: 2,
                        left: 10,
                        right: 10,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              SizedBox(
                                height: 50,
                                width: 50,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(40),
                                  child: product.product[0].productImages
                                              .isNotEmpty &&
                                          product.product[0].productImages[0]
                                              .imageUrl.isNotEmpty
                                      ? Image.network(
                                          '$SERVER_URL${product.product[0].productImages[0].imageUrl}',
                                          height: 100,
                                          width: 100,
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) =>
                                                  Image.asset(
                                            Assets.noImageAvailable,
                                            height: 100,
                                            width: 100,
                                            fit: BoxFit.fill,
                                          ),
                                        )
                                      : Image.asset(
                                          Assets.noImageAvailable,
                                          height: 100,
                                          width: 100,
                                          fit: BoxFit.fill,
                                        ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                product.product[index].name,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Appcolors.black,
                                ),
                              ),
                            ],
                          ),
                          const Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                          ),
                        ],
                      ),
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
