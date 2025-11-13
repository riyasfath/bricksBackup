import 'package:bricksnmix/Controller/WishlistController.dart';
import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Screens/profile/edit_profile/editProfile.dart';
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
    final AccessController accessController = Get.put(AccessController());
    wishlistController.onInit();

    var screenSize = MediaQuery.of(context).size;
    var height = screenSize.height;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Wishlist'.tr,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Appcolors.black,
              ),
            ),
            Obx(
              () => accessController.profileCompletionStatus.isTrue
                  ? const SizedBox()
                  : InkWell(
                      onTap: () {
                        Get.to(() => const EditProfileScreen());
                      },
                      child: Container(
                        height: 20,
                        width: 160,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.0),
                          border: Border.all(
                            width: 1,
                            color: Appcolors.red,
                            style: BorderStyle.solid,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            "Complete Your Profile !".tr,
                            style: TextStyle(
                              color: Appcolors.red,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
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
                        // controller.onInit();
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
      bottomNavigationBar: Obx(
        () => wishlistController.wishlistList.isEmpty
            ? const SizedBox()
            : Padding(
                padding: const EdgeInsets.only(
                  bottom: 5.0,
                  right: 12,
                  left: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Total : ".tr,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      wishlistController.wishlistTotalPrice.toString(),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),
              ),
      ),
    );
  }
}
