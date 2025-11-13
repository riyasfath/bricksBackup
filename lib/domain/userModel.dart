import 'dart:convert';

class UserModel {
  String firstName;
  String lastName;
  String emailId;
  String username;
  String mobileNumber;
  String address;
  String postCode;
  String city;
  String state;
  String country;
  bool isProfileCompleted;

  UserModel({
    required this.firstName,
    required this.lastName,
    required this.emailId,
    required this.username,
    required this.mobileNumber,
    required this.address,
    required this.postCode,
    required this.city,
    required this.state,
    required this.country,
    required this.isProfileCompleted,
  });

  factory UserModel.fromRawJson(String str) =>
      UserModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        firstName: json['first_name'] ?? '',
        lastName: json['last_name'] ?? '',
        emailId: json['email'] ?? '',
        username: json['username'] ?? '',
        mobileNumber: json['mobile_number'] ?? '',
        address: json['address'] ?? '',
        postCode: json['post_code'] ?? '',
        city: json['city'] ?? '',
        state: json['state'] ?? '',
        country: json['country'] ?? '',
        isProfileCompleted: json['is_profile_completed'] ?? true,
      );

  Map<String, dynamic> toJson() => {
        "first_name": firstName,
        "last_name": lastName,
        "email": emailId,
        "username": username,
        "mobile_number": mobileNumber,
        "address": address,
        "post_code": postCode,
        "city": city,
        "state": state,
        "country": country,
        "is_profile_completed": isProfileCompleted,
      };
}
