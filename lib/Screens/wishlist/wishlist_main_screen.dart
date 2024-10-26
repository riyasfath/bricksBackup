import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/LoginController.dart';
import 'package:bricksnmix/Controller/WishlistController.dart';
import 'package:bricksnmix/Custom_Widget/popups/wishlist_delete_popup.dart';
import 'package:bricksnmix/Screens/auth/login.dart';
import 'package:bricksnmix/Screens/wishlist/empty_wishlist.dart';
import 'package:bricksnmix/domain/wishlistModel.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WishlistMainScreen extends StatelessWidget {
  const WishlistMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginController loginController = Get.find<LoginController>();
    final WishlistController wishlistController = Get.put(WishlistController());
    wishlistController.onInit();

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 175, 211, 176),
      appBar: AppBar(
        title: const Text(
          'Wishlist',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: false,
      ),
      body: GetBuilder<WishlistController>(
        init: WishlistController(),
        builder: (controller) {
          return Obx(
            () {
              if (controller.wishlistDataLoading.isTrue) {
                return const Center(child: CircularProgressIndicator());
              }
              if (loginController.checkingIsLoggedIn.isFalse) {
                Future.microtask(() => Get.to(() => const Login()));
                return const SizedBox();
              } else if (controller.wishlistList.isEmpty) {
                controller.onInit();
                return const EmptyWishlist();
              } else {
                return ListView.builder(
                  itemCount: controller.wishlistList.length,
                  itemBuilder: (context, index) {
                    var wishlistItem = controller.wishlistList[index];
                    return WishlistCard(wishlistItem: wishlistItem);
                  },
                );
              }
            },
          );
        },
      ),
    );
  }
}

class WishlistCard extends StatelessWidget {
  final WishlistModel wishlistItem;

  const WishlistCard({super.key, required this.wishlistItem});

  @override
  Widget build(BuildContext context) {
    final CartController cartController = Get.put(CartController());
    String SERVER_URL = ApiConfig.baseUrl;
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        height: height * 0.16,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Appcolors.pureWhite,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: SizedBox(
                  height: height * 0.13,
                  width: width * 0.40,
                  // height: 110,
                  // width: 150,
                  child: wishlistItem.productImages != null &&
                          Uri.tryParse(wishlistItem.productImages!)
                                  ?.isAbsolute ==
                              false
                      ? Image.network(
                          '$SERVER_URL${wishlistItem.productImages}',
                          height: 100,
                          width: 100,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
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
              SizedBox(width: width * 0.01),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Text(
                    //   wishlistItem.productName,
                    //   style: const TextStyle(
                    //     fontSize: 18,
                    //     fontWeight: FontWeight.bold,
                    //   ),
                    // ),
                    Text(
                      wishlistItem.productName.length > 7
                          ? '${wishlistItem.productName.substring(0, 7)}..'
                          : wishlistItem.productName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    Text(
                      wishlistItem.pricePerItem.toString(),
                      style: const TextStyle(
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    InkWell(
                      onTap: () {
                        cartController.addToCart(wishlistItem.productId);
                      },
                      child: Container(
                        height: height * 0.053,
                        width: width * 0.3,
                        decoration: BoxDecoration(
                          color: Appcolors.forestGreen,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Center(
                          child: Text(
                            "Add To Cart",
                            style: TextStyle(
                              color: Appcolors.pureWhite,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      showDeleteWishlistDialog(context, wishlistItem.productId);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
