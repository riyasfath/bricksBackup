import 'dart:convert';

class OrderSummaryProductModel {
  int productId;
  String productName;
  double offerPrice;
  String productImages;
  int quantity;
  double offerPercent;
  double actualPrice;
  double deliveryCharge;

  OrderSummaryProductModel({
    required this.productId,
    required this.productName,
    required this.offerPrice,
    required this.productImages,
    required this.quantity,
    required this.offerPercent,
    required this.actualPrice,
    required this.deliveryCharge,
  });

  factory OrderSummaryProductModel.fromJson(Map<String, dynamic> json) =>
      OrderSummaryProductModel(
        productId: json["id"] ?? 0,
        productName: json["name"] ?? '',
        offerPrice: json["price"] ?? 0.0,
        productImages: json["product_images"] ?? '',
        quantity: json["quantity"] ?? 0,
        offerPercent: json["offer_percent"] ?? 0.0,
        actualPrice: json["actual_price"] ?? 0.0,
        deliveryCharge: json["delivery_charge"] ?? 0.0,
      );

  Map<String, dynamic> toJson() => {
        "id": productId,
        "name": productName,
        "price": offerPrice,
        "product_images": productImages,
        "quantity": quantity,
        "offer_percent": offerPercent,
        "actual_price": actualPrice,
        "delivery_charge": deliveryCharge,
      };
}

class OrderSummaryResponse {
  List<OrderSummaryProductModel> products; // List of products
  double deliveryCharge; // Total delivery charge
  double actualPrices; // Total actual prices of products
  double offerPrice; // Total offer price of products
  double totalPrice; // Final total price

  // Constructor
  OrderSummaryResponse({
    required this.products,
    required this.deliveryCharge,
    required this.actualPrices,
    required this.offerPrice,
    required this.totalPrice,
  });

  // Factory constructor to create an instance from JSON data
  factory OrderSummaryResponse.fromJson(Map<String, dynamic> json) {
    // Extracting the products from JSON and converting them to List<OrderSummaryProductModel>
    List<OrderSummaryProductModel> productList = (json["Data"] as List)
        .map((item) => OrderSummaryProductModel.fromJson(item))
        .toList();

    // Returning an instance of OrderSummaryResponse with all fields populated
    return OrderSummaryResponse(
      products: productList,
      deliveryCharge: json["delivery_charge"] ?? 0.0,
      actualPrices: json["actual_prices"] ?? 0.0,
      offerPrice: json["offer_price"] ?? 0.0,
      totalPrice: json["total_price"] ?? 0.0,
    );
  }

  // Method to convert this instance back to JSON if needed
  Map<String, dynamic> toJson() => {
        "Data": products.map((product) => product.toJson()).toList(),
        "delivery_charge": deliveryCharge,
        "actual_prices": actualPrices,
        "offer_price": offerPrice,
        "total_price": totalPrice,
      };
}
