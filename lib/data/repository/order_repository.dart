import 'package:intl/intl.dart';
import '../models/order_model.dart';
import '../models/cart_item_model.dart';

class OrderRepository {
  final List<OrderModel> _orders = [];

  Future<OrderModel> placeOrder({
    required String restaurantId,
    required String restaurantName,
    required List<CartItemModel> items,
    required double total,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final ts = DateTime.now();
    final id = 'ord_${DateFormat('yyyyMMdd_HHmmss').format(ts)}';
    final order = OrderModel(
      id: id,
      restaurantId: restaurantId,
      restaurantName: restaurantName,
      createdAt: ts,
      items: items,
      total: total,
      status: OrderStatus.placed,
    );
    _orders.insert(0, order);
    return order;
  }

  Future<List<OrderModel>> history() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return List.unmodifiable(_orders);
  }
}
