// search_model.dart
class SearchModel {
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
  // String productRating;
  double? productRating;

  SearchModel({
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
    // required this.productRating,
    this.productRating,
  });

  factory SearchModel.fromJson(Map<String, dynamic> json) {
    return SearchModel(
      id: json['id'],
      vendor: json['vendor'],
      category: json['category'],
      subcategory: json['subcategory'],
      brand: json['brand'] ?? 0,
      name: json['name'],
      price: json['price'].toDouble(),
      offerPercent: json['offer_percent']?.toDouble(),
      actualPrice: json['actual_price'].toDouble(),
      description: json['description'],
      stock: json['stock'],
      stockStatus: json['stock_status'],
      minOrderQuantity: json['min_order_quantity'],
      deliveryCharge: json['delivery_charge'].toDouble(),
      productImages: (json['product_images'] as List)
          .map((imageJson) => ProductImage.fromJson(imageJson))
          .toList(),
      // productRating: json["product_rating"] ?? '',
      productRating: json["product_rating"].toDouble(),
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
