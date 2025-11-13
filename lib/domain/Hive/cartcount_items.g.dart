// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cartcount_items.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CartCountItemsAdapter extends TypeAdapter<CartCountItems> {
  @override
  final int typeId = 2;

  @override
  CartCountItems read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CartCountItems(
      cartCount: fields[0] as int,
    );
  }

  @override
  void write(BinaryWriter writer, CartCountItems obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.cartCount);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CartCountItemsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
