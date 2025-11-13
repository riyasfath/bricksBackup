class SponsorProductModel {
  int id;
  String name;
  double? price;
  List<ProductImage> productImages;

  SponsorProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.productImages,
  });

  factory SponsorProductModel.fromJson(Map<String, dynamic> json) {
    return SponsorProductModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      price: json['price'],
      productImages: (json['product_images'] as List)
          .map((imageJson) => ProductImage.fromJson(imageJson))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'product_images': productImages.map((image) => image.toJson()).toList(),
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
