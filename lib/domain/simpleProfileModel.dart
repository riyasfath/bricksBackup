import 'dart:convert';

class SimpleProfileModel {
  String email;
  String mobile;

  SimpleProfileModel({
    required this.email,
    required this.mobile,
  });

  factory SimpleProfileModel.fromRawJson(String str) =>
      SimpleProfileModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SimpleProfileModel.fromJson(Map<String, dynamic> json) =>
      SimpleProfileModel(
        email: json["email"] ?? '',
        mobile: json["mobile"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "email": email,
        "mobile": mobile,
      };
}
