import 'dart:convert';

class BannerModel {
  int id;
  String title;
  String? image;

  BannerModel({
    required this.id,
    required this.title,
    required this.image,
  });

  factory BannerModel.fromRawJson(String str) =>
      BannerModel.fromJson(json.decode(str));


  String toRawJson() => json.encode(toJson());

  factory BannerModel.fromJson(Map<String, dynamic> json) =>
      BannerModel(
        id: json["id"] ?? 0,
        title: json["title"] ?? '',
        image: json["banner"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "banner": image,
      };
}
