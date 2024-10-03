import 'dart:convert';

class CartModel {
  int productId;
  String productName;
  int quantity;
  double pricePerItem;
  double totalPrice;
  String productImages;

  CartModel({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.pricePerItem,
    required this.totalPrice,
    required this.productImages,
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
        productImages: json["product_images"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "product_name": productName,
        "quantity": quantity,
        "price_per_item": pricePerItem,
        "total_price": totalPrice,
        "product_images": productImages,
      };
}
