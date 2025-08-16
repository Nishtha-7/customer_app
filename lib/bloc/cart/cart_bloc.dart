import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/menu_item_model.dart';
import '../../data/models/cart_item_model.dart';
import '../../data/repository/cart_repository.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartRepository _repo;

  CartBloc(this._repo) : super(CartUpdated(const [], 0)) {
    on<CartAddItem>((e, emit) {
      _repo.add(e.item);
      emit(CartUpdated(_repo.items, _repo.total));
    });

    on<CartRemoveItem>((e, emit) {
      _repo.remove(e.item);
      emit(CartUpdated(_repo.items, _repo.total));
    });

    on<CartDeleteItem>((e, emit) {
      _repo.delete(e.item);
      emit(CartUpdated(_repo.items, _repo.total));
    });

    on<CartClear>((e, emit) {
      _repo.clear();
      emit(CartUpdated(_repo.items, _repo.total));
    });
  }
}
