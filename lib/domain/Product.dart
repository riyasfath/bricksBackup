class Product {
  final String name;
  final double originalprice;
  final double offerPrice;
  final String image;
  final String discount;

  bool isWishlisted;

  Product({
    required this.name,
    required this.originalprice,
    required this.offerPrice,
    required this.image,
    required this.discount,
    this.isWishlisted = false,
  });
}
