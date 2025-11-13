import 'package:hive/hive.dart';

part 'cart_item.g.dart';

@HiveType(typeId: 0)
class CartItem extends HiveObject {
  @HiveField(0)
  int productId;

  @HiveField(1)
  String productName;

  @HiveField(2)
  double totalPrice;

  @HiveField(3)
  int quantity;

  @HiveField(4)
  String productImages;

  @HiveField(5)
  DateTime createdAt;

  CartItem({
    required this.productId,
    required this.productName,
    required this.totalPrice,
    required this.quantity,
    required this.productImages,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();
}
