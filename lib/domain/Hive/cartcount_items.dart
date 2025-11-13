import 'package:hive/hive.dart';

part 'cartcount_items.g.dart';

@HiveType(typeId: 2)
class CartCountItems extends HiveObject {
  @HiveField(0)
  int cartCount;

  CartCountItems({required this.cartCount});
}
