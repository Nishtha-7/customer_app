part of 'cart_bloc.dart';

abstract class CartState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CartUpdated extends CartState {
  final List<CartItemModel> items;
  final double total;
  CartUpdated(this.items, this.total);
  @override
  List<Object?> get props => [items, total];
}
