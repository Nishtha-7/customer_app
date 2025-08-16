import '../data providers/mock_data_provider.dart';
import '../models/restaurant_model.dart';

class RestaurantRepository {
  Future<List<RestaurantModel>> fetchRestaurants({String? query}) async {
    await Future.delayed(const Duration(milliseconds: 350));
    final all = MockDataProvider.restaurants;
    if (query == null || query.trim().isEmpty) return all;
    return all.where((r) =>
    r.name.toLowerCase().contains(query.toLowerCase()) ||
        r.cuisine.toLowerCase().contains(query.toLowerCase())).toList();
  }
}
