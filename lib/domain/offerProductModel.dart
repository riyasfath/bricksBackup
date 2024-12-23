import 'package:bricksnmix/domain/productModel.dart';

class OfferProductModel {
  String offerTitle;
  String banner;
  List<ProductModel> product;

  OfferProductModel({
    required this.offerTitle,
    required this.banner,
    required this.product,
  });

  factory OfferProductModel.fromJson(Map<String, dynamic> json) {
    return OfferProductModel(
      offerTitle: json['offer_title'],
      banner: json['banner'],
      product: (json['products'] as List)
          .map((productJson) => ProductModel.fromJson(productJson))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'offer_title': offerTitle,
      'banner': banner,
      'products': product.map((prod) => prod.toJson()).toList()
    };
  }
}
