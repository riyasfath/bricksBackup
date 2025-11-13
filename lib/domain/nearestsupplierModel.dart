import 'dart:convert';

class NearestModel {
  int sellerId;
  String name;
  String location;
  String mailId;
  String logo;

  NearestModel({
    required this.sellerId,
    required this.name,
    required this.location,
    required this.mailId,
    required this.logo,
  });

  factory NearestModel.fromRawJson(String str) =>
      NearestModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NearestModel.fromJson(Map<String, dynamic> json) => NearestModel(
        sellerId: json["seller_id"] ?? 0,
        name: json["name"] ?? '',
        location: json["location"] ?? '',
        mailId: json["mail_id"] ?? '',
        logo: json["logo"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "seller_id": sellerId,
        "name": name,
        "location": location,
        "mail_id": mailId,
        "logo": logo,
      };
}
