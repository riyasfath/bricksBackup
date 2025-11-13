import 'package:bricksnmix/Controller/WishlistController.dart';
import 'package:bricksnmix/Screens/search/category_search_page.dart';
import 'package:bricksnmix/Screens/wishlist/old_wishlist_items.dart';
import 'package:bricksnmix/Screens/wishlist/empty_wishlist.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WishlistScreen extends StatelessWidget {
  WishlistScreen({super.key});
  final WishlistController wishlistController = Get.put(WishlistController());

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Wishlist',
            style:
                TextStyle(fontWeight: FontWeight.bold, color: Appcolors.black),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: IconButton(
                icon: const Icon(
                  Icons.shopping_cart,
                  color: Appcolors.black,
                ),
                onPressed: () {
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (context) => const MyCart(),
                  //   ),
                  // );
                },
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    width: width * 0.76,
                    height: height * 0.05,
                    child: TextFormField(
                      decoration: InputDecoration(
                        hintText: 'Search',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(9.0),
                          borderSide: const BorderSide(
                            color: Appcolors.grey,
                            width: 1,
                          ),
                        ),
                        filled: true,
                        fillColor: Appcolors.pureWhite,
                        suffixIcon: const Icon(Icons.search),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: const BorderSide(
                            color: Appcolors.grey,
                            style: BorderStyle.solid,
                            width: 1,
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 8.0,
                          horizontal: 10.0,
                        ),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CategorySearchPage(),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: Appcolors.grey,
                        width: 1,
                      ),
                      color: Appcolors.pureWhite,
                    ),
                    width: width * 0.10,
                    height: height * 0.047,
                    child: Image.asset("assets/filtericon.png"),
                  ),
                ],
              ),
            ),
            Expanded(
              child: GetBuilder<WishlistController>(
                init: WishlistController(),
                builder: (controller) {
                  return Obx(() {
                    if (controller.wishlistDataLoading.isTrue) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (controller.wishlistList.isEmpty) {
                      controller.onInit();
                      return const EmptyWishlist();
                    } else {
                      return Column(
                        children: [
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              SizedBox(width: 60),
                              Expanded(
                                flex: 2,
                                child: Text(
                                  'Name',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Appcolors.forestGreen,
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Text(
                                  'Offer',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Appcolors.forestGreen,
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Text(
                                  'Price',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Appcolors.forestGreen,
                                  ),
                                ),
                              ),
                              SizedBox(width: 140),
                            ],
                          ),
                          Expanded(
                            child: ListView.builder(
                              itemCount: controller.wishlistList.length,
                              itemBuilder: (context, index) {
                                var wishlistItem =
                                    controller.wishlistList[index];
                                return WishlistItem(
                                  productImages:
                                      wishlistItem.productImages ?? '',
                                  productName: wishlistItem.productName,
                                  pricePerItem: wishlistItem.pricePerItem,
                                  productId: wishlistItem.productId,
                                  quantity: wishlistItem.minOrderQuantity,
                                );
                              },
                            ),
                          ),
                        ],
                      );
                    }
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
