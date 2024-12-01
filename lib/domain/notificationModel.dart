import 'dart:convert';

class NotificationModel {
  String message;
  bool isRead;

  NotificationModel({
    required this.message,
    required this.isRead,
  });

  factory NotificationModel.fromRawJson(String str) =>
      NotificationModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      NotificationModel(
        message: json["message"] ?? '',
        isRead: json["is_read"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "is_read": isRead,
      };
}
