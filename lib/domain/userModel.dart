import 'dart:convert';

class UserModel {
  String displayName;
  String name;
  String mobile;
  String address;
  String email;
  String phone;
  String slug;
  String city;
  String pincode;
  String state;
  String country;

  UserModel({
    required this.displayName,
    required this.name,
    required this.mobile,
    required this.address,
    required this.email,
    required this.phone,
    required this.slug,
    required this.city,
    required this.pincode,
    required this.state,
    required this.country,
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
        slug: json["slug"] ?? '',
        city: json["city"] ?? '',
        pincode: json["post_code"] ?? '',
        state: json["state"] ?? '',
        country: json["country"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "display_name": displayName,
        "name": name,
        "mobile_number": mobile,
        "address": address,
        "email": email,
        "phone": phone,
        "slug": slug,
        "city": city,
        "post_code": pincode,
        "state": state,
        "country": country,
      };
}
