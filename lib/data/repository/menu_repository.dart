import '../data providers/mock_data_provider.dart';
import '../models/menu_item_model.dart';

class MenuRepository {
  Future<List<MenuItemModel>> fetchMenu(String restaurantId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return MockDataProvider.menu
        .where((m) => m.restaurantId == restaurantId)
        .toList();
  }
}
