// To parse this JSON data, do
//
//     final subcategorymodel = subcategorymodelFromJson(jsonString);

import 'dart:convert';

List<Subcategorymodel> subcategorymodelFromJson(String str) =>
    List<Subcategorymodel>.from(
        json.decode(str).map((x) => Subcategorymodel.fromJson(x)));

String subcategorymodelToJson(List<Subcategorymodel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Subcategorymodel {
  int? id;
  int? category;
  String? name;
  String? image;

  Subcategorymodel({
    this.id,
    this.category,
    this.name,
    this.image,
  });

  factory Subcategorymodel.fromJson(Map<String, dynamic> json) =>
      Subcategorymodel(
        id: json["id"],
        category: json["category"],
        name: json["name"],
        image: json["image"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "category": category,
        "name": name,
        "image": image,
      };
}
