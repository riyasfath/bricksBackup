class OrdersModel {
  int id;
  String orderNumber;
  String status;
  bool isApproved;
  String deliveryFrom;
  String deliveryTo;
  String deliveryDate;
  int quantity;
  String name;
  double price;
  List<ProductImage> productImages;

  OrdersModel({
    required this.id,
    required this.orderNumber,
    required this.status,
    required this.isApproved,
    required this.deliveryFrom,
    required this.deliveryTo,
    required this.deliveryDate,
    required this.quantity,
    required this.name,
    required this.price,
    required this.productImages,
  });

  factory OrdersModel.fromJson(Map<String, dynamic> json) {
    return OrdersModel(
      id: json['id'] ?? 0,
      orderNumber: json['order_number'] ?? '',
      status: json['status'] ?? '',
      isApproved: json['is_approved'],
      deliveryFrom: json['delivery_from'] ?? '',
      deliveryTo: json['delivery_to'] ?? '',
      deliveryDate: json['delivery_date'] ?? '',
      quantity: json['quantity'] ?? 0,
      name: json['name'] ?? '',
      price: (json['price'] ?? 0.0).toDouble(),
      productImages: (json['product_images'] as List?)
              ?.map((imageJson) => ProductImage.fromJson(imageJson))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'order_number': orderNumber,
      'status': status,
      'is_approved': isApproved,
      'delivery_from': deliveryFrom,
      'delivery_to': deliveryTo,
      'delivery_date': deliveryDate,
      'quantity': quantity,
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
