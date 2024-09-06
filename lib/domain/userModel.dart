import 'dart:convert';

class UserModel {
  String displayName;
  String name;
  String mobile;
  String address;
  String email;
  String phone;
  String slug;

  UserModel({
    required this.displayName,
    required this.name,
    required this.mobile,
    required this.address,
    required this.email,
    required this.phone,
    required this.slug,
  });

  factory UserModel.fromRawJson(String str) =>
      UserModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
  
        displayName: json["display_name"] ?? '',
        name: json["name"] ?? '',
        mobile: json["mobile_number"] ?? '',
        address: json["address"] ?? '',
        email: json["email"] ?? '',
        phone: json["phone"] ?? '',
        slug: json["slug"] ?? 'default_slug',
      );

  Map<String, dynamic> toJson() => {
        "display_name": displayName,
        "name": name,
        "mobile": mobile,
        "address": address,
        "email": email,
        "phone": phone,
        "slug": slug,
      };
}
