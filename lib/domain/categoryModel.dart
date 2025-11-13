import 'dart:convert';

import 'package:bricksnmix/domain/SubCategoryModel.dart';

class CategoryModel {
  int id;
  String name;
  String? image;
  List<SubCategoryModel> subcategories;

  CategoryModel({
    required this.id,
    required this.name,
    required this.image,
    required this.subcategories,
  });

  factory CategoryModel.fromRawJson(String str) =>
      CategoryModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
        id: json["id"] ?? 0,
        name: json["name"] ?? '',
        image: json["image"],
        subcategories: json["subcategories"] != null
            ? List<SubCategoryModel>.from(
                json["subcategories"].map((x) => SubCategoryModel.fromJson(x)))
            : [],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "image": image,
        "subcategories": List<dynamic>.from(
          subcategories.map((x) => x.toJson()),
        ),
      };
}
