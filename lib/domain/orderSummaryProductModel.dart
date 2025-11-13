class OrderSummaryProductModel {
  int productId;
  String productName;
  double offerPrice;
  String productImages;
  int quantity;
  double offerPercent;
  double actualPrice;
  double deliveryCharge;
  double cgst;
  double sgst;

  OrderSummaryProductModel({
    required this.productId,
    required this.productName,
    required this.offerPrice,
    required this.productImages,
    required this.quantity,
    required this.offerPercent,
    required this.actualPrice,
    required this.deliveryCharge,
    required this.cgst,
    required this.sgst,
  });

  factory OrderSummaryProductModel.fromJson(Map<String, dynamic> json) =>
      OrderSummaryProductModel(
        productId: json["id"] ?? 0,
        productName: json["name"] ?? '',
        offerPrice: _toDouble(json["price"]),
        productImages: json["product_images"] ?? '',
        quantity: json["quantity"] ?? 0,
        offerPercent: _toDouble(json["offer_percent"]),
        actualPrice: _toDouble(json["actual_price"]),
        deliveryCharge: _toDouble(json["delivery_charge"]),
        cgst: _toDouble(json["cgst"]),
        sgst: _toDouble(json["sgst"]),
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
        "cgst": cgst,
        "sgst": sgst,
      };

  static double _toDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }
}

class OrderSummaryResponse {
  List<OrderSummaryProductModel> products;
  double deliveryCharge;
  double actualPrices;
  double offerPrice;
  double totalPrice;
  double cgst;
  double sgst;

  OrderSummaryResponse({
    required this.products,
    required this.deliveryCharge,
    required this.actualPrices,
    required this.offerPrice,
    required this.totalPrice,
    required this.cgst,
    required this.sgst,
  });

  factory OrderSummaryResponse.fromJson(Map<String, dynamic> json) {
    List<OrderSummaryProductModel> productList = [];

    if (json["Data"] != null && json["Data"] is List) {
      productList = (json["Data"] as List)
          .map((item) => OrderSummaryProductModel.fromJson(item))
          .toList();
    }

    return OrderSummaryResponse(
      products: productList,
      deliveryCharge: _toDouble(json["delivery_charge"]),
      actualPrices: _toDouble(json["actual_prices"]),
      offerPrice: _toDouble(json["offer_price"]),
      totalPrice: _toDouble(json["total_price"]),
      cgst: _toDouble(json["cgst"]),
      sgst: _toDouble(json["sgst"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "Data": products.map((product) => product.toJson()).toList(),
        "delivery_charge": deliveryCharge,
        "actual_prices": actualPrices,
        "offer_price": offerPrice,
        "total_price": totalPrice,
        "cgst": cgst,
        "sgst": sgst,
      };

  static double _toDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }
}
