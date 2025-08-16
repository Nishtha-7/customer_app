import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/order_model.dart';
import '../../data/models/cart_item_model.dart';
import '../../data/repository/order_repository.dart';

part 'order_event.dart';
part 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final OrderRepository _repo;

  OrderBloc(this._repo) : super(OrderInitial()) {
    on<PlaceOrder>((e, emit) async {
      emit(OrderPlacing());
      try {
        final o = await _repo.placeOrder(
          restaurantId: e.restaurantId,
          restaurantName: e.restaurantName,
          items: e.items,
          total: e.total,
        );
        emit(OrderPlaced(o));
      } catch (err) {
        emit(OrderError(err.toString()));
      }
    });
  }
}
