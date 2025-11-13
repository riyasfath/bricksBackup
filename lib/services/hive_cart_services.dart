import 'package:bricksnmix/domain/Hive/cart_item.dart';
import 'package:hive_flutter/adapters.dart';

class HiveCartServices {
  static final Box<CartItem> _cartBox = Hive.box<CartItem>('cartBox');

  static Future<String?> saveCartItems(CartItem hiveCartItems) async {
    try {
      final existingItems = _cartBox.values
          .where((item) => item.productId == hiveCartItems.productId)
          .toList();

      if (existingItems.isNotEmpty) {
        final existingItem = existingItems.first;
        existingItem.quantity += hiveCartItems.quantity;
        await existingItem.save();
      } else {
        final cartItem = CartItem(
          productId: hiveCartItems.productId,
          productName: hiveCartItems.productName,
          totalPrice: hiveCartItems.totalPrice,
          quantity: hiveCartItems.quantity,
          productImages: hiveCartItems.productImages,
        );

        await _cartBox.add(cartItem);
      }

      return null;
    } catch (e) {
      print("Error adding cart item: $e");
      return "failed";
    }
  }

  static Future<List<CartItem>> getAllCartItems() async {
    final cartProducts = _cartBox.values.map((cartItem) {
      return CartItem(
        productId: cartItem.productId,
        productName: cartItem.productName,
        totalPrice: cartItem.totalPrice,
        quantity: cartItem.quantity,
        productImages: cartItem.productImages,
        createdAt: cartItem.createdAt,
      );
    }).toList();

    return cartProducts;
  }

  static Future<String?> updateHiveCart(int productId, int newQuantity) async {
    try {
      final cartItem =
          _cartBox.values.firstWhere((item) => item.productId == productId);

      cartItem.quantity = newQuantity;
      await cartItem.save();

      return null;
    } catch (e) {
      if (e is StateError) {
        return "Product not found";
      }
      print("Error updating cart item: $e");
      return "Update failed";
    }
  }

  static Future<String?> deleteFromHiveCart(productId) async {
    try {
      final cartItem =
          _cartBox.values.firstWhere((item) => item.productId == productId);

      await _cartBox.delete(cartItem.key);
      return null;
    } catch (e) {
      if (e is StateError) {
        return "Product not found";
      }
      print("Error Deleting cart item: $e");
      return "Deletion failed";
    }
  }
}
