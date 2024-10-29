import 'package:hive/hive.dart';

part 'wishlist_item.g.dart';

@HiveType(typeId: 0)
class WishlistItems extends HiveObject {
  @HiveField(0)
  String productId;

  @HiveField(1)
  String productName;

  @HiveField(2)
  double productPrice;

  @HiveField(3)
  int quantity;

  @HiveField(4)
  String createdAt;

  WishlistItems({
    required this.productId,
    required this.productName,
    required this.productPrice,
    required this.quantity,
    required this.createdAt,
  });
}
