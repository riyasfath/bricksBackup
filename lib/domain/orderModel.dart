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
  double actualPrice;
  double deliveryCharge;
  double subTotal;
  String paymentMethod;
  List<ProductImage> productImages;
  List<Address> address;
  String orderStatus;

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
    required this.actualPrice,
    required this.deliveryCharge,
    required this.subTotal,
    required this.paymentMethod,
    required this.productImages,
    required this.address,
    required this.orderStatus,
  });

  factory OrdersModel.fromJson(Map<String, dynamic> json) {
    return OrdersModel(
      id: json['id'] ?? 0,
      orderNumber: json['order_number'] ?? '',
      status: json['order_state'] ?? '',
      isApproved: json['is_approved'] ?? false,
      deliveryFrom: json['delivery_from'] ?? '',
      deliveryTo: json['delivery_to'] ?? '',
      deliveryDate: json['delivery_date'] ?? '',
      quantity: json['quantity'] ?? 0,
      name: json['name'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      actualPrice: (json['actual_price'] as num?)?.toDouble() ?? 0.0,
      deliveryCharge: (json['delivery_charge'] as num?)?.toDouble() ?? 0.0,
      subTotal: (json['subtotal'] as num?)?.toDouble() ?? 0.0,
      paymentMethod: json['payment_type'] ?? '',
      productImages: (json['product_images'] as List?)
              ?.map((imageJson) => ProductImage.fromJson(imageJson))
              .toList() ??
          [],
      address: (json['address'] as List?)
              ?.map((addressJson) => Address.fromJson(addressJson))
              .toList() ??
          [],
      orderStatus: json['order_status'] ?? '',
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
      'actual_price': actualPrice,
      'delivery_charge': deliveryCharge,
      'subtotal': subTotal,
      'payment_type': paymentMethod,
      'product_images': productImages.map((image) => image.toJson()).toList(),
      'address': address.map((addr) => addr.toJson()).toList(),
      'order_status': orderStatus,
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

class Address {
  String name;
  String houseName;
  String city;
  String state;
  int pincode;
  String mobileNumber;

  Address({
    required this.name,
    required this.houseName,
    required this.city,
    required this.state,
    required this.pincode,
    required this.mobileNumber,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      name: json['name'],
      houseName: json['house_name'],
      city: json['city'],
      state: json['state'],
      pincode: json['pincode'],
      mobileNumber: json['mobile_number'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'house_name': houseName,
      'city': city,
      'state': state,
      'pincode': pincode,
      'mobile_number': mobileNumber,
    };
  }
}
