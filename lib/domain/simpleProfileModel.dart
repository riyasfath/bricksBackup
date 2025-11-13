import 'dart:convert';

class SimpleProfileModel {
  String name;
  String organization;
  String emailId;
  String mobileNumber;
  String country;

  SimpleProfileModel({
    required this.name,
    required this.organization,
    required this.emailId,
    required this.mobileNumber,
    required this.country,
  });

  factory SimpleProfileModel.fromRawJson(String str) =>
      SimpleProfileModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SimpleProfileModel.fromJson(Map<String, dynamic> json) =>
      SimpleProfileModel(
        name: json["name"] ?? '',
        organization: json["organization"] ?? '',
        emailId: json["email"] ?? '',
        mobileNumber: json["mobile"] ?? '',
        country: json["country"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "organization": organization,
        "email": emailId,
        "mobile": mobileNumber,
        "country": country,
      };
}
