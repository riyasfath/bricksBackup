import 'package:bricksnmix/domain/productModel.dart';

class OfferProductSearchModel {
  String offerTitle;
  String banner;
  List<ProductModel> product;

  OfferProductSearchModel({
    required this.offerTitle,
    required this.banner,
    required this.product,
  });

  factory OfferProductSearchModel.fromJson(Map<String, dynamic> json) {
    return OfferProductSearchModel(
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
