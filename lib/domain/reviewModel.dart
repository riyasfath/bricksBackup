import 'dart:convert';

class ReviewModel {
  int reviewId;
  int productId;
  double rating;
  String comments;
  String username;
  String createdAt;

  ReviewModel({
    required this.reviewId,
    required this.productId,
    required this.rating,
    required this.comments,
    required this.username,
    required this.createdAt,
  });

  factory ReviewModel.fromRawJson(String str) =>
      ReviewModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReviewModel.fromJson(Map<String, dynamic> json) => ReviewModel(
        reviewId: json["id"] ?? 0,
        productId: json["product_id"] ?? 0,
        rating: json["rating"]?.toDouble() ?? 0.0,
        comments: json["comments"] ?? '',
        username: json["username"] ?? '',
        createdAt: json["created_at"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": reviewId,
        "product_id": productId,
        "rating": rating,
        "comments": comments,
        "username": username,
        "created_at": createdAt,
      };
}
