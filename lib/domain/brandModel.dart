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
        brandId: json["seller_id"] ?? 0,
        brandName: json["name"] ?? '',
        image: json["logo"],
      );

  Map<String, dynamic> toJson() => {
        "seller_id": brandId,
        "name": brandName,
        "logo": image,
      };
}
