import 'package:bricksnmix/domain/productModel.dart';

class OfferProductModel {
  int id;
  String offerId;
  String offerTitle;
  String offerBanner;
  int productId;
  String productName;
  String description;
  double productRating;
  int productReview;
  String brand;
  double specialDiscountPercentage;
  List<ProductImage> productImages;

  OfferProductModel({
    required this.id,
    required this.offerId,
    required this.offerTitle,
    required this.offerBanner,
    required this.productId,
    required this.productName,
    required this.description,
    required this.productRating,
    required this.productReview,
    required this.brand,
    required this.specialDiscountPercentage,
    required this.productImages,
  });

  factory OfferProductModel.fromJson(Map<String, dynamic> json) {
    return OfferProductModel(
      id: json['id'] ?? 0,
      offerId: json['offer_id'] ?? "",
      offerTitle: json['offer_title'] ?? "",
      offerBanner: json['offer_banner'] ?? "",
      productId: json['product_id'] ?? 0,
      productName: json['product_name'] ?? "",
      description: json['description'] ?? "",
      productRating: json['product_rating'] ?? 0.0,
      productReview: json['product_review_count'] ?? 0,
      brand: json['brand'] ?? "",
      productImages: (json['product_image'] as List)
          .map((imageJson) => ProductImage.fromJson(imageJson))
          .toList(),
      specialDiscountPercentage: json['special_discount_percentage'] ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'offer_id': offerId,
      'offer_title': offerTitle,
      'offer_banner': offerBanner,
      'product_id': productId,
      'product_name': productName,
      'description': description,
      'product_rating': productRating,
      'product_review_count': productReview,
      'brand': brand,
      'product_image': productImages.map((image) => image.toJson()).toList(),
      'special_discount_percentage': specialDiscountPercentage,
    };
  }
}
