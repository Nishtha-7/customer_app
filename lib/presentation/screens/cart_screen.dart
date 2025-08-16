import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/cart/cart_bloc.dart';
import '../../bloc/order/order_bloc.dart';
import '../../app_router.dart';
import '../../data/repository/order_repository.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderBloc = OrderBloc(context.read<OrderRepository>());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
          title: const Text('Your Cart')),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          final s = state as CartUpdated;
          if (s.items.isEmpty) {
            return const Center(child: Text('Your cart is empty'));
          }
          final restaurantId = s.items.first.item.restaurantId;
          final restaurantName = 'Selected Restaurant';

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: s.items.length,
                  itemBuilder: (context, i) {
                    final ci = s.items[i];
                    return ListTile(
                      title: Text(ci.item.name),
                      subtitle: Text('₹${ci.item.price.toStringAsFixed(0)}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () =>
                                context.read<CartBloc>().add(CartRemoveItem(ci.item)),
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          Text('${ci.qty}'),
                          IconButton(
                            onPressed: () =>
                                context.read<CartBloc>().add(CartAddItem(ci.item)),
                            icon: const Icon(Icons.add_circle_outline),
                          ),
                          IconButton(
                            onPressed: () =>
                                context.read<CartBloc>().add(CartDeleteItem(ci.item)),
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total', style: TextStyle(fontWeight: FontWeight.w600)),
                        Text('₹${s.total.toStringAsFixed(0)}'),
                      ],
                    ),
                    const SizedBox(height: 12),
                    BlocConsumer<OrderBloc, OrderState>(
                      bloc: orderBloc,
                      listener: (context, state) {
                        if (state is OrderPlaced) {
                          context.read<CartBloc>().add(const CartClear());
                          Navigator.pushReplacementNamed(context, AppRouter.orderConfirmation);
                        }
                        if (state is OrderError) {
                          ScaffoldMessenger.of(context)
                              .showSnackBar(SnackBar(content: Text(state.message)));
                        }
                      },
                      builder: (context, st) {
                        return ElevatedButton(
                          onPressed: st is OrderPlacing
                              ? null
                              : () {
                            orderBloc.add(PlaceOrder(
                              restaurantId: restaurantId,
                              restaurantName: restaurantName,
                              items: s.items,
                              total: s.total,
                            ));
                          },
                          child: st is OrderPlacing
                              ? const CircularProgressIndicator()
                              : const Text('Place order'),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
