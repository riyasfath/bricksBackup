import 'dart:convert';

class UserModel {
  String mobileNumber;
  String address;
  String postCode;
  String city;
  String state;
  String country;

  UserModel({
    required this.mobileNumber,
    required this.address,
    required this.postCode,
    required this.city,
    required this.state,
    required this.country,
  });

  factory UserModel.fromRawJson(String str) =>
      UserModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        mobileNumber: json['mobile_number'],
        address: json['address'],
        postCode: json['post_code'],
        city: json['city'],
        state: json['state'],
        country: json['country'],
      );

  Map<String, dynamic> toJson() => {
        "mobile_number": mobileNumber,
        "address": address,
        "post_code": postCode,
        "city": city,
        "state": state,
        "country": country,
      };
}
