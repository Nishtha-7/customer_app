import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/order_model.dart';
import '../../data/repository/order_repository.dart';

part 'order_history_event.dart';
part 'order_history_state.dart';

class OrderHistoryBloc extends Bloc<OrderHistoryEvent, OrderHistoryState> {
  final OrderRepository _repo;

  OrderHistoryBloc(this._repo) : super(OrderHistoryLoading()) {
    on<FetchOrderHistory>((e, emit) async {
      emit(OrderHistoryLoading());
      try {
        final data = await _repo.history();
        emit(OrderHistoryLoaded(data));
      } catch (err) {
        emit(OrderHistoryError(err.toString()));
      }
    });
  }
}
