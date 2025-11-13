import 'dart:convert';

class HomeCategoryModel {
  int id;
  String name;
  String? image;

  HomeCategoryModel({
    required this.id,
    required this.name,
    required this.image,
  });

  factory HomeCategoryModel.fromRawJson(String str) =>
      HomeCategoryModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory HomeCategoryModel.fromJson(Map<String, dynamic> json) =>
      HomeCategoryModel(
        id: json["id"] ?? 0,
        name: json["name"] ?? '',
        image: json["image"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "image": image,
      };
}
