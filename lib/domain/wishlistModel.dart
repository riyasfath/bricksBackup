import 'dart:convert';

class WishlistModel {
  int productId;
  String productName;
  String? productImages;
  double pricePerItem;
  double deliveryCharge;
  int minOrderQuantity;
  String createdAt;

  WishlistModel({
    required this.productId,
    required this.productName,
    required this.productImages,
    required this.pricePerItem,
    required this.deliveryCharge,
    required this.minOrderQuantity,
    required this.createdAt,
  });

  factory WishlistModel.fromRawJson(String str) =>
      WishlistModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory WishlistModel.fromJson(Map<String, dynamic> json) => WishlistModel(
        productId: json["product_id"] ?? 0,
        productName: json["product_name"] ?? '',
        productImages: json["product_images"],
        pricePerItem: json["price_per_item"]?.toDouble() ?? 0.0,
        deliveryCharge: json["delivery_charge"]?.toDouble() ?? 0.0,
        minOrderQuantity: json["min_order_quantity"] ?? 0,
        createdAt: json["created_at"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "product_name": productName,
        "product_images": productImages,
        "price_per_item": pricePerItem,
        "delivery_charge": deliveryCharge,
        "min_order_quantity": minOrderQuantity,
        "created_at": createdAt,
      };
}
