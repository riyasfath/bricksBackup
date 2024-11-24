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
        title: const Text(
          'Wishlist',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Appcolors.black,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              icon: const Icon(
                Icons.shopping_cart,
                color: Appcolors.black,
              ),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await wishlistController.getWishlistProduct();
        },
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              //   children: [
              //     SizedBox(
              //       width: width * 0.76,
              //       height: height * 0.05,
              //       child: TextFormField(
              //         decoration: InputDecoration(
              //           hintText: 'Search',
              //           border: OutlineInputBorder(
              //             borderRadius: BorderRadius.circular(9.0),
              //             borderSide: const BorderSide(
              //               color: Appcolors.grey,
              //               width: 1,
              //             ),
              //           ),
              //           filled: true,
              //           fillColor: Appcolors.pureWhite,
              //           suffixIcon: const Icon(Icons.search),
              //           focusedBorder: OutlineInputBorder(
              //             borderRadius: BorderRadius.circular(8.0),
              //             borderSide: const BorderSide(
              //               color: Appcolors.grey,
              //               style: BorderStyle.solid,
              //               width: 1,
              //             ),
              //           ),
              //           contentPadding: const EdgeInsets.symmetric(
              //             vertical: 8.0,
              //             horizontal: 10.0,
              //           ),
              //         ),
              //         onTap: () {
              //           Navigator.push(
              //             context,
              //             MaterialPageRoute(
              //               builder: (context) => const CategorySearchPage(),
              //             ),
              //           );
              //         },
              //       ),
              //     ),
              //     const SizedBox(width: 8),
              //     Container(
              //       decoration: BoxDecoration(
              //         borderRadius: BorderRadius.circular(10),
              //         border: Border.all(
              //           color: Appcolors.grey,
              //           width: 1,
              //         ),
              //         color: Appcolors.pureWhite,
              //       ),
              //       width: width * 0.12,
              //       height: height * 0.047,
              //       child: Image.asset("assets/filtericon.png"),
              //     ),
              //   ],
              // ),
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
                              productDescription:
                                  "Bricks are durable building....",
                              pricePerItem: wishlistItem.pricePerItem,
                              productId: wishlistItem.productId,
                              quantity: wishlistItem.minOrderQuantity,
                              //offerPercent: wishlistItem.offerPercent,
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
    );
  }
}
