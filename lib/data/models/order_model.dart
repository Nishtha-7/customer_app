import 'cart_item_model.dart';

enum OrderStatus { placed, preparing, outForDelivery, delivered, cancelled }

class OrderModel {
  final String id;
  final String restaurantId;
  final String restaurantName;
  final DateTime createdAt;
  final List<CartItemModel> items;
  final double total;
  final OrderStatus status;

  OrderModel({
    required this.id,
    required this.restaurantId,
    required this.restaurantName,
    required this.createdAt,
    required this.items,
    required this.total,
    required this.status,
  });

  OrderModel copyWith({OrderStatus? status}) => OrderModel(
    id: id,
    restaurantId: restaurantId,
    restaurantName: restaurantName,
    createdAt: createdAt,
    items: items,
    total: total,
    status: status ?? this.status,
  );
}
