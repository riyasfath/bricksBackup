import 'package:bricksnmix/Controller/LoginController.dart';
import 'package:bricksnmix/Controller/WishlistController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showDeleteWishlistDialog(BuildContext context, productId) {
  Get.lazyPut(() => WishlistController());

  final WishlistController wishlistController = Get.find<WishlistController>();
  final LoginController loginController = Get.put(LoginController());

  showGeneralDialog(
    context: context,
    pageBuilder: (context, animation1, animation2) {
      return Container();
    },
    transitionDuration: const Duration(milliseconds: 300),
    transitionBuilder: (context, a1, a2, widget) {
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 1), // Start from bottom
          end: Offset.zero, // End at center
        ).animate(a1),
        child: FadeTransition(
          opacity: Tween<double>(begin: 0.5, end: 1.0).animate(a1),
          child: AlertDialog(
            title: const Text(
              "Confirm Delete",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(13.0),
            ),
            content: const Text(
              "Are you sure you want to delete this item from the wishlist?",
              style: TextStyle(fontSize: 16),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Get.back();
                },
                child: const Text(
                  "Cancel",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              TextButton(
                onPressed: () async {
                  Get.back();
                  await Future.delayed(const Duration(milliseconds: 200));

                  loginController.checkingIsLoggedIn.isTrue
                      ? await wishlistController.deleteWishlist(productId)
                      : await wishlistController.deleteHiveWishlist(productId);
                },
                child: const Text(
                  "Delete",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
