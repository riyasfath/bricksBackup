import 'package:bricksnmix/domain/Hive/wishlist_item.dart';
import 'package:hive_flutter/adapters.dart';

class HiveWishlistServices {
  static final Box<WishlistItems> _wishlistBox =
      Hive.box<WishlistItems>('wishlistBox');

  static Future<String?> saveWishlistItems(
      WishlistItems hiveWishlistItems) async {
    try {
      final wishlistItems = WishlistItems(
        productId: hiveWishlistItems.productId,
        productName: hiveWishlistItems.productName,
        pricePerItem: hiveWishlistItems.pricePerItem,
        quantity: hiveWishlistItems.quantity,
        productImages: hiveWishlistItems.productImages,
      );

      await _wishlistBox.add(wishlistItems);
      print("--- added to wishlist-----");
      return null;
    } catch (e) {
      print("Error adding Wishlist item: $e");
      return "failed";
    }
  }

  static Future<List<WishlistItems>> getAllWishlistItems() async {
    final wishlistProducts = _wishlistBox.values.map((wishlistItems) {
      return WishlistItems(
        productId: wishlistItems.productId,
        productName: wishlistItems.productName,
        pricePerItem: wishlistItems.pricePerItem,
        quantity: wishlistItems.quantity,
        createdAt: wishlistItems.createdAt,
        productImages: wishlistItems.productImages,
      );
    }).toList();

    return wishlistProducts;
  }

  static Future<String?> deleteFromHiveWishlist(productId) async {
    try {
      final wishlistItem =
          _wishlistBox.values.firstWhere((item) => item.productId == productId);

      await _wishlistBox.delete(wishlistItem.key);
      return null;
    } catch (e) {
      if (e is StateError) {
        return "Product not found";
      }
      print("Error Deleting Wishlist item: $e");
      return "Deletion failed";
    }
  }
}
