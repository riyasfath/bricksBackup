import 'dart:convert';

// class ContactModel {
//   String status;
//   String message;
//   List<ContactData> data;

//   ContactModel({
//     required this.status,
//     required this.message,
//     required this.data,
//   });

//   factory ContactModel.fromRawJson(String str) =>
//       ContactModel.fromJson(json.decode(str));

//   String toRawJson() => json.encode(toJson());

//   factory ContactModel.fromJson(Map<String, dynamic> json) => ContactModel(
//         status: json["Status"] ?? '',
//         message: json["message"] ?? '',
//         data: List<ContactData>.from(
//             json["Data"].map((x) => ContactData.fromJson(x))),
//       );

//   Map<String, dynamic> toJson() => {
//         "Status": status,
//         "message": message,
//         "Data": List<dynamic>.from(data.map((x) => x.toJson())),
//       };
// }

class ContactModel {
  String purpose;
  String phoneNumber;
  String content;

  ContactModel({
    required this.purpose,
    required this.phoneNumber,
    required this.content,
  });

  factory ContactModel.fromRawJson(String str) =>
      ContactModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ContactModel.fromJson(Map<String, dynamic> json) => ContactModel(
        purpose: json["purpose"] ?? '',
        phoneNumber: json["phone_number"] ?? '',
        content: json["content"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "purpose": purpose,
        "phone_number": phoneNumber,
        "content": content,
      };
}