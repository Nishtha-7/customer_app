import '../models/cart_item_model.dart';
import '../models/menu_item_model.dart';

class CartRepository {
  final List<CartItemModel> _items = [];

  List<CartItemModel> get items => List.unmodifiable(_items);

  void add(MenuItemModel item) {
    final idx = _items.indexWhere((e) => e.item.id == item.id);
    if (idx == -1) {
      _items.add(CartItemModel(item: item, qty: 1));
    } else {
      _items[idx] = _items[idx].copyWith(qty: _items[idx].qty + 1);
    }
  }

  void remove(MenuItemModel item) {
    final idx = _items.indexWhere((e) => e.item.id == item.id);
    if (idx == -1) return;
    final current = _items[idx];
    if (current.qty <= 1) {
      _items.removeAt(idx);
    } else {
      _items[idx] = current.copyWith(qty: current.qty - 1);
    }
  }

  void delete(MenuItemModel item) {
    _items.removeWhere((e) => e.item.id == item.id);
  }

  void clear() => _items.clear();

  double get total => _items.fold(0, (sum, e) => sum + e.total);
}
