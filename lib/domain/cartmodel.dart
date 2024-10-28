import 'dart:convert';
import 'package:hive/hive.dart';

// part 'cartmodel.g.dart';

// @HiveType(typeId: 0)
class CartModel {
  // @HiveField(0)
  int productId;

  // @HiveField(1)
  String productName;

  // @HiveField(2)
  int quantity;

  // @HiveField(3)
  double pricePerItem;

  // @HiveField(4)
  double totalPrice;

  // @HiveField(5)
  String? productImages;

  // @HiveField(6)
  double deliveryCharge;

  // @HiveField(7)
  int minOrderQuantity;

  // @HiveField(8)
  String createdAt;

  CartModel({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.pricePerItem,
    required this.totalPrice,
    required this.productImages,
    required this.deliveryCharge,
    required this.minOrderQuantity,
    required this.createdAt,
  });

  factory CartModel.fromRawJson(String str) =>
      CartModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CartModel.fromJson(Map<String, dynamic> json) => CartModel(
        productId: json["product_id"] ?? 0,
        productName: json["product_name"] ?? '',
        quantity: json["quantity"] ?? 0,
        pricePerItem: json["price_per_item"]?.toDouble() ?? 0.0,
        totalPrice: json["total_price"]?.toDouble() ?? 0.0,
        productImages: json["product_images"],
        deliveryCharge: json["delivery_charge"]?.toDouble() ?? 0.0,
        minOrderQuantity: json["min_order_quantity"] ?? 0,
        createdAt: json["created_at"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "product_name": productName,
        "quantity": quantity,
        "price_per_item": pricePerItem,
        "total_price": totalPrice,
        "product_images": productImages,
        "delivery_charge": deliveryCharge,
        "min_order_quantity": minOrderQuantity,
        "created_at": createdAt,
      };
}
