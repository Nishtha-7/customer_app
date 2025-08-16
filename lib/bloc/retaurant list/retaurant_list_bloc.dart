import 'package:customers_zomato_app/bloc/retaurant%20list/retaurant_list_event.dart';
import 'package:customers_zomato_app/bloc/retaurant%20list/retaurant_list_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repository/retaurant_repository.dart';


class RestaurantListBloc extends Bloc<RestaurantListEvent, RestaurantListState> {
  final RestaurantRepository repository;

  RestaurantListBloc(this.repository) : super(RestaurantListLoading()) {
    on<FetchRestaurants>(_onFetchRestaurants);
  }

  Future<void> _onFetchRestaurants(
      FetchRestaurants event,
      Emitter<RestaurantListState> emit,
      ) async {
    emit(RestaurantListLoading());
    try {
      final data = await repository.fetchRestaurants(query: event.query);
      emit(RestaurantListLoaded(data));
    } catch (e) {
      emit(RestaurantListError(e.toString()));
    }
  }
}
