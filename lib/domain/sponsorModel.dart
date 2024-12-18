import 'dart:convert';

class SponsorModel {
  int sponsorId;
  String sponsorName;
  String? image;

  SponsorModel({
    required this.sponsorId,
    required this.sponsorName,
    required this.image,
  });

  factory SponsorModel.fromRawJson(String str) =>
      SponsorModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SponsorModel.fromJson(Map<String, dynamic> json) => SponsorModel(
        sponsorId: json["seller_id"] ?? 0,
        sponsorName: json["name"] ?? '',
        image: json["logo"],
      );

  Map<String, dynamic> toJson() => {
        "seller_id": sponsorId,
        "name": sponsorName,
        "logo": image,
      };
}
