import 'menu_item_model.dart';

class CartItemModel {
  final MenuItemModel item;
  final int qty;

  CartItemModel({required this.item, required this.qty});

  CartItemModel copyWith({MenuItemModel? item, int? qty}) =>
      CartItemModel(item: item ?? this.item, qty: qty ?? this.qty);

  double get total => qty * item.price;
}
