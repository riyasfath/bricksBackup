import 'package:hive/hive.dart';

part 'wishlist_item.g.dart';

@HiveType(typeId: 1)
class WishlistItems extends HiveObject {
  @HiveField(0)
  int productId;

  @HiveField(1)
  String productName;

  @HiveField(2)
  double pricePerItem;

  @HiveField(3)
  int quantity;

  @HiveField(4)
  String productImages;

  @HiveField(5)
  DateTime createdAt;

  WishlistItems({
    required this.productId,
    required this.productName,
    required this.pricePerItem,
    required this.quantity,
    required this.productImages,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();
}
