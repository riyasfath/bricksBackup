import 'dart:convert';

class AddressModel {
  int addressId;
  String name;
  String mobile;
  String houseName;
  String place;
  int pincode;
  String state;
  String landmark;

  AddressModel({
    required this.addressId,
    required this.name,
    required this.mobile,
    required this.houseName,
    required this.place,
    required this.pincode,
    required this.state,
    required this.landmark,
  });

  factory AddressModel.fromRawJson(String str) =>
      AddressModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddressModel.fromJson(Map<String, dynamic> json) => AddressModel(
        addressId: json["id"] ?? 0,
        name: json["name"] ?? '',
        mobile: json["mobile"] ?? '',
        houseName: json["housename"] ?? '',
        place: json["place"],
        pincode: json["pincode"] ?? 0,
        state: json["state"],
        landmark: json["landmark"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": addressId,
        "name": name,
        "mobile": mobile,
        "housename": houseName,
        "place": place,
        "pincode": pincode,
        "state": state,
        "landmark": landmark,
      };
}
