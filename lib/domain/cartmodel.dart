import 'dart:convert';

class CartModel {
  int productId;
  String productName;
  int quantity;
  double pricePerItem;
  double totalPrice;
  String? productImages;
  double deliveryCharge;
  int minOrderQuantity;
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
        minOrderQuantity: json["minimum_order_quantity"] ?? 0,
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
        "minimum_order_quantity": minOrderQuantity,
        "created_at": createdAt,
      };
}
