import 'package:equatable/equatable.dart';

abstract class RestaurantListEvent extends Equatable {
  const RestaurantListEvent();

  @override
  List<Object?> get props => [];
}

class FetchRestaurants extends RestaurantListEvent {
  final String? query;
  const FetchRestaurants({this.query});

  @override
  List<Object?> get props => [query];
}
