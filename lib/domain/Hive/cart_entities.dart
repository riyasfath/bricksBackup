class CartEntities {
  final int productId;
  final String productName;
  final double productPrice;
  final int quantity;
  final String createdAt;

  CartEntities({
    required this.productId,
    required this.productName,
    required this.productPrice,
    required this.quantity,
    required this.createdAt,
  });
}
