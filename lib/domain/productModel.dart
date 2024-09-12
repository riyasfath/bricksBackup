import 'dart:convert';

class ProductModel {
  // int productId;
  int id;
  // int vendor;
  // int category;
  String name;
  double price;
  double offerPercent;
  double actualPrice;
  String? image;
  // String description;
  String productRating;
  // int stock;

  ProductModel({
    // required this.productId,
    required this.id,
    // required this.vendor,
    // required this.category,
    required this.name,
    required this.price,
    required this.offerPercent,
    required this.actualPrice,
    required this.image,
    // required this.description,
    required this.productRating,
    // required this.stock,
  });

  factory ProductModel.fromRawJson(String str) =>
      ProductModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
        // productId: json["product_id"] ?? 0,
        id: json["id"] ?? 0,
        // vendor: json["vendor"],
        // category: json["category"],
        name: json["name"] ?? '',
        price: json["price"] ?? '',
        offerPercent: json["offer_percent"] ?? '',
        actualPrice: json["actual_price"] ?? '',
        image: json["image"],
        // description: json["description"],
        productRating: json["product_rating"] ?? '',
        // stock: json["stock"],
      );

  Map<String, dynamic> toJson() => {
        // "productId": productId,
        "id": id,
        // "vendor": vendor,
        // "category": category,
        "name": name,
        "price": price,
        "offerPercent": offerPercent,
        "actualPrice": actualPrice,
        "image": image,
        // "description": description,
        "productRating": productRating,
        // "stock": stock,
      };
}
