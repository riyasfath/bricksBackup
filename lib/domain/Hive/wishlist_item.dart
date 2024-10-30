import 'package:hive/hive.dart';

part 'wishlist_item.g.dart';

@HiveType(typeId: 1)
class WishlistItems extends HiveObject {
  @HiveField(0)
  int productId;

  @HiveField(1)
  String productName;

  @HiveField(2)
  double productPrice;

  @HiveField(3)
  int quantity;

  @HiveField(4)
  DateTime createdAt;

  WishlistItems({
    required this.productId,
    required this.productName,
    required this.productPrice,
    required this.quantity,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();
}
