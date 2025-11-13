import 'dart:convert';

class NotificationModel {
  int id;
  String heading;
  String message;
  bool isRead;
  DateTime createdAt;

  NotificationModel({
    required this.id,
    required this.heading,
    required this.message,
    required this.isRead,
    required this.createdAt,
  });

  factory NotificationModel.fromRawJson(String str) =>
      NotificationModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      NotificationModel(
        id: json['id'],
        heading: json['heading'] ?? '',
        message: json["message"] ?? '',
        isRead: json["is_read"],
        createdAt: DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'heading': heading,
        "message": message,
        "is_read": isRead,
        "created_at": createdAt.toIso8601String(),
      };
}
