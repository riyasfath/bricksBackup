import 'dart:convert';

class SupplierBrandModel {
  int brandId;
  String owner;
  String brandName;
  String? image;
  String? brandBanner;

  SupplierBrandModel({
    required this.brandId,
    required this.owner,
    required this.brandName,
    required this.image,
    required this.brandBanner,
  });

  factory SupplierBrandModel.fromRawJson(String str) =>
      SupplierBrandModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SupplierBrandModel.fromJson(Map<String, dynamic> json) =>
      SupplierBrandModel(
        brandId: json["id"] ?? 0,
        owner: json["owner"] ?? '',
        brandName: json["brandname"] ?? '',
        image: json["image"],
        brandBanner: json["brand_banner"],
      );

  Map<String, dynamic> toJson() => {
        "id": brandId,
        "owner": owner,
        "brandname": brandName,
        "image": image,
        "brand_banner": brandBanner,
      };
}
