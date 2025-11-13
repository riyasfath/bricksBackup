import 'dart:convert';

class BrandModel {
  int brandId;
  String brandName;
  String? image;

  BrandModel({
    required this.brandId,
    required this.brandName,
    required this.image,
  });

  factory BrandModel.fromRawJson(String str) =>
      BrandModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BrandModel.fromJson(Map<String, dynamic> json) => BrandModel(
        brandId: json["id"] ?? 0,
        brandName: json["brandname"] ?? '',
        image: json["image"],
      );

  Map<String, dynamic> toJson() => {
        "id": brandId,
        "brandname": brandName,
        "image": image,
      };
}
