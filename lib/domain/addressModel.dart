import 'dart:convert';

class AddressModel {
  int addressId;
  String name;
  String mobile;
  String houseName;
  String country;
  String state;
  String city;
  String landmark;
  int pincode;

  AddressModel({
    required this.addressId,
    required this.name,
    required this.mobile,
    required this.houseName,
    required this.state,
    required this.city,
    required this.landmark,
    required this.pincode,
    required this.country,
  });

  factory AddressModel.fromRawJson(String str) =>
      AddressModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddressModel.fromJson(Map<String, dynamic> json) => AddressModel(
        addressId: json["id"] ?? 0,
        name: json["name"] ?? '',
        mobile: json["mobile"] ?? '',
        houseName: json["housename"] ?? '',
        country: json["country"] ?? '',
        state: json["state"] ?? '',
        city: json["city"] ?? '',
        landmark: json["landmark"] ?? '',
        pincode: json["pincode"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "id": addressId,
        "name": name,
        "mobile": mobile,
        "housename": houseName,
        "country": country,
        "state": state,
        "city": city,
        "landmark": landmark,
        "pincode": pincode,
      };
}
