part of 'cart_bloc.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();
  @override
  List<Object?> get props => [];
}

class CartAddItem extends CartEvent {
  final MenuItemModel item;
  const CartAddItem(this.item);
}

class CartRemoveItem extends CartEvent {
  final MenuItemModel item;
  const CartRemoveItem(this.item);
}

class CartDeleteItem extends CartEvent {
  final MenuItemModel item;
  const CartDeleteItem(this.item);
}

class CartClear extends CartEvent {
  const CartClear();
}
