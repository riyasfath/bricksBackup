import 'dart:convert';

class SubCategoryModel {
  int id;
  int category;
  String name;
  String? image;

  SubCategoryModel({
    required this.id,
    required this.category,
    required this.name,
    required this.image,
  });

  factory SubCategoryModel.fromRawJson(String str) =>
      SubCategoryModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SubCategoryModel.fromJson(Map<String, dynamic> json) =>
      SubCategoryModel(
        id: json["id"] ?? 0,
        category: json["category"] ?? 0,
        name: json["name"] ?? '',
        image: json["image"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "category": category,
        "name": name,
        "image": image,
      };
}