import 'package:bricksnmix/Controller/WishlistController.dart';
import 'package:bricksnmix/Screens/search/category_search_page.dart';
import 'package:bricksnmix/Screens/wishlist/empty_wishlist.dart';
import 'package:bricksnmix/Screens/wishlist/wishlist_card.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Wishlist extends StatelessWidget {
  const Wishlist({super.key});

  @override
  Widget build(BuildContext context) {
    final WishlistController wishlistController = Get.put(WishlistController());
    wishlistController.onInit();

    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Wishlist',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Appcolors.black,
              ),
            ),
            Text(
              "Complete Your Profile !",
              style: TextStyle(
                color: Appcolors.red,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await wishlistController.getWishlistProduct();
        },
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              SizedBox(
                height: height * 0.01,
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
                        return ListView.separated(
                          itemCount: controller.wishlistList.length,
                          itemBuilder: (context, index) {
                            var wishlistItem = controller.wishlistList[index];
                            return WishlistCard(
                              index: index,
                              productImages: wishlistItem.productImages ?? '',
                              productName: wishlistItem.productName,
                              productDescription: wishlistItem.description,
                              pricePerItem: wishlistItem.pricePerItem,
                              productId: wishlistItem.productId,
                              quantity: wishlistItem.minOrderQuantity,
                              offerPercent: wishlistItem.offerPercent,
                            );
                          },
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: 8.0),
                        );
                      }
                    });
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const Padding(
        padding: EdgeInsets.only(
          bottom: 5.0,
          right: 12,
          left: 12,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Total : ",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "5000 ",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}
