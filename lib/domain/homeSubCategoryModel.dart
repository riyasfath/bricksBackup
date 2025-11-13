import 'dart:convert';

class HomeSubcategoryModel {
  int id;
  int category;
  String name;
  String? image;

  HomeSubcategoryModel({
    required this.id,
    required this.category,
    required this.name,
    required this.image,
  });

  factory HomeSubcategoryModel.fromRawJson(String str) =>
      HomeSubcategoryModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory HomeSubcategoryModel.fromJson(Map<String, dynamic> json) =>
      HomeSubcategoryModel(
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
