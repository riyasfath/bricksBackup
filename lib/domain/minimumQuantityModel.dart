import 'dart:convert';

class MinimumQuantityModel {
  int minOrderQuantity;
  int minOrderQuantityTwo;
  int minOrderQuantityThree;
  int minOrderQuantityFour;
  int minOrderQuantityFive;

  MinimumQuantityModel({
    required this.minOrderQuantity,
    required this.minOrderQuantityTwo,
    required this.minOrderQuantityThree,
    required this.minOrderQuantityFour,
    required this.minOrderQuantityFive,
  });

  factory MinimumQuantityModel.fromRawJson(String str) =>
      MinimumQuantityModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MinimumQuantityModel.fromJson(Map<String, dynamic> json) =>
      MinimumQuantityModel(
        minOrderQuantity: json["min_order_quantity"] ?? 0,
        minOrderQuantityTwo: json["min_order_quantity_two"] ?? 0,
        minOrderQuantityThree: json["min_order_quantity_three"] ?? 0,
        minOrderQuantityFour: json["min_order_quantity_four"] ?? 0,
        minOrderQuantityFive: json["min_order_quantity_five"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "min_order_quantity": minOrderQuantity,
        "min_order_quantity_two": minOrderQuantityTwo,
        "min_order_quantity_three": minOrderQuantityThree,
        "min_order_quantity_four": minOrderQuantityFour,
        "min_order_quantity_five": minOrderQuantityFive,
      };
}
