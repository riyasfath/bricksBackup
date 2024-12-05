import 'dart:convert';

class SimpleProfileModel {
  String email;
  String mobile;
  String username;

  SimpleProfileModel({
    required this.email,
    required this.mobile,
    required this.username,
  });

  factory SimpleProfileModel.fromRawJson(String str) =>
      SimpleProfileModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SimpleProfileModel.fromJson(Map<String, dynamic> json) =>
      SimpleProfileModel(
        email: json["email"] ?? '',
        mobile: json["mobile"] ?? '',
        username: json["username"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "email": email,
        "mobile": mobile,
        "username": username,
      };
}
