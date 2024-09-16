import 'dart:convert';

SellerProductModel sellerProductModelFromJson(String str) =>
    SellerProductModel.fromJson(json.decode(str));

String sellerProductModelToJson(SellerProductModel data) =>
    json.encode(data.toJson());

class SellerProductModel {
  int id;
  String name;
  String? image;
  int stock;
  String? detail;

  SellerProductModel({
    required this.id,
    required this.name,
    required this.image,
    required this.stock,
    this.detail,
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
        detail: json["detail"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "image": image,
        "stock": stock,
        "detail": detail,
      };
}
