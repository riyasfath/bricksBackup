import 'dart:convert';

class SponsorModel {
  int sponsorId;
  String title;
  String? image;

  SponsorModel({
    required this.sponsorId,
    required this.title,
    required this.image,
  });

  factory SponsorModel.fromRawJson(String str) =>
      SponsorModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SponsorModel.fromJson(Map<String, dynamic> json) => SponsorModel(
        sponsorId: json["id"] ?? 0,
        title: json["title"] ?? '',
        image: json["banner"],
      );

  Map<String, dynamic> toJson() => {
        "id": sponsorId,
        "title": title,
        "banner": image,
      };
}
