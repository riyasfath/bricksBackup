class ProductModel {
  int id;
  int vendor;
  int category;
  int subcategory;
  int brand;
  String name;
  double price;
  double? offerPercent;
  double actualPrice;
  String description;
  int stock;
  bool stockStatus;
  int minOrderQuantity;
  double deliveryCharge;
  List<ProductImage> productImages;
  double? productRating;
  int productReviewCount;
  int deliveryTime;
  bool isWishlisted;
  bool isPurchased;
  double cgst;
  double sgst;

  ProductModel({
    required this.id,
    required this.vendor,
    required this.category,
    required this.subcategory,
    required this.brand,
    required this.name,
    required this.price,
    this.offerPercent,
    required this.actualPrice,
    required this.description,
    required this.stock,
    required this.stockStatus,
    required this.minOrderQuantity,
    required this.deliveryCharge,
    required this.productImages,
    this.productRating,
    required this.productReviewCount,
    required this.deliveryTime,
    required this.isWishlisted,
    required this.isPurchased,
    required this.cgst,
    required this.sgst,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? 0,
      vendor: json['vendor'] ?? 0,
      category: json['category'] ?? 0,
      subcategory: json['subcategory'] ?? 0,
      brand: json['brand'] ?? 0,
      name: json['name'],
      price: (json['price'] ?? 0).toDouble(),
      offerPercent: json['offer_percent'] != null
          ? (json['offer_percent']).toDouble()
          : null,
      actualPrice: (json['actual_price'] ?? 0).toDouble(),
      description: json['description'],
      stock: json['stock'] ?? 0,
      stockStatus: json['stock_status'],
      minOrderQuantity: json['min_order_quantity'] ?? 0,
      deliveryCharge: (json['delivery_charge'] ?? 0).toDouble(),
      productImages: (json['product_images'] as List)
          .map((imageJson) => ProductImage.fromJson(imageJson))
          .toList(),
      productRating: json["product_rating"] != null
          ? (json["product_rating"]).toDouble()
          : null,
      productReviewCount: json["product_review_count"] ?? 0,
      deliveryTime: json["delivery_time"] ?? 0,
      isWishlisted: json["wishlisted"],
      isPurchased: json['purchased'],
      cgst: (json['cgst'] ?? 0).toDouble(),
      sgst: (json['sgst'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'vendor': vendor,
      'category': category,
      'subcategory': subcategory,
      'brand': brand,
      'name': name,
      'price': price,
      'offer_percent': offerPercent,
      'actual_price': actualPrice,
      'description': description,
      'stock': stock,
      'stock_status': stockStatus,
      'min_order_quantity': minOrderQuantity,
      'delivery_charge': deliveryCharge,
      'product_images': productImages.map((image) => image.toJson()).toList(),
      // "productRating": productRating,
      "product_rating": productRating,
      "product_review_count": productReviewCount,
      "delivery_time": deliveryTime,
      "wishlisted": isWishlisted,
      'purchased': isPurchased,
      'cgst': cgst,
      'sgst': sgst,
    };
  }
}

class ProductImage {
  int id;
  String imageUrl;

  ProductImage({
    required this.id,
    required this.imageUrl,
  });

  factory ProductImage.fromJson(Map<String, dynamic> json) {
    return ProductImage(
      id: json['id'],
      imageUrl: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': imageUrl,
    };
  }
}
