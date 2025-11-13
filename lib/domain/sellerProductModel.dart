import 'dart:convert';

class SellerProductModel {
  int id;
  String name;
  String? image;
  int stock;
  String description;
  bool stockStatus;
  int actualPrice; // Added
  int price; // Added
  int categoryId; // Added
  int subcategoryId; // Added
  int noOfUnits; // Added
  int minimumQuantity; // Added
  int deliveryCharge; // Added

  SellerProductModel({
    required this.id,
    required this.name,
    required this.image,
    required this.stock,
    required this.description,
    required this.stockStatus,
    required this.actualPrice, // Initialize the new fields
    required this.price,
    required this.categoryId,
    required this.subcategoryId,
    required this.noOfUnits,
    required this.minimumQuantity,
    required this.deliveryCharge,
  });

  factory SellerProductModel.fromRawJson(String str) =>
      SellerProductModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SellerProductModel.fromJson(Map<String, dynamic> json) =>
      SellerProductModel(
        id: json["id"] ?? 0,
        name: json["name"] ?? '',
        image: json["image"],
        stock: json["stock"] ?? 0,
        description: json["detail"] ?? '',
        stockStatus: json["stock_status"] ?? false,
        actualPrice: json["actual_price"] ?? 0, // Map new fields
        price: json["price"] ?? 0,
        categoryId: json["category_id"] ?? 0,
        subcategoryId: json["subcategory_id"] ?? 0,
        noOfUnits: json["no_of_units"] ?? 0,
        minimumQuantity: json["minimum_quantity"] ?? 0,
        deliveryCharge: json["delivery_charge"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "image": image,
        "stock": stock,
        "detail": description,
        "stock_status": stockStatus,
        "actual_price": actualPrice, // Include new fields in serialization
        "price": price,
        "category_id": categoryId,
        "subcategory_id": subcategoryId,
        "no_of_units": noOfUnits,
        "minimum_quantity": minimumQuantity,
        "delivery_charge": deliveryCharge,
      };
}
