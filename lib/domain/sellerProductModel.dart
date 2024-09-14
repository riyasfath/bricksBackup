import 'dart:convert';

class SellerProductModel {
  int id;
  String name;
  String? image;
  int stock;

  SellerProductModel({
    required this.id,
    required this.name,
    required this.image,
    required this.stock,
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
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "image": image,
        "stock": stock,
      };
}
