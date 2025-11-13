import 'dart:convert';

class WishlistModel {
  int productId;
  String productName;
  String description;
  String? productImages;
  double pricePerItem;
  double deliveryCharge;
  double offerPercent;
  int minOrderQuantity;
  String createdAt;

  WishlistModel({
    required this.productId,
    required this.productName,
    required this.description,
    required this.productImages,
    required this.pricePerItem,
    required this.deliveryCharge,
    required this.offerPercent,
    required this.minOrderQuantity,
    required this.createdAt,
  });

  factory WishlistModel.fromRawJson(String str) =>
      WishlistModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory WishlistModel.fromJson(Map<String, dynamic> json) => WishlistModel(
        productId: json["product_id"] ?? 0,
        productName: json["product_name"] ?? '',
        description: json["description"] ?? '',
        productImages: json["product_images"],
        pricePerItem: json["price_per_item"]?.toDouble() ?? 0.0,
        deliveryCharge: json["delivery_charge"]?.toDouble() ?? 0.0,
        offerPercent: json['offer_percent'].toDouble(),
        minOrderQuantity: json["min_order_quantity"] ?? 0,
        createdAt: json["created_at"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "product_name": productName,
        "description": description,
        "product_images": productImages,
        "price_per_item": pricePerItem,
        "delivery_charge": deliveryCharge,
        'offer_percent': offerPercent,
        "min_order_quantity": minOrderQuantity,
        "created_at": createdAt,
      };
}
