import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/order history/order_history_bloc.dart';
import 'package:intl/intl.dart';

import '../../data/repository/order_repository.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  late final OrderHistoryBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = OrderHistoryBloc(context.read<OrderRepository>())..add(const FetchOrderHistory());
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final df = DateFormat('MMM d, h:mm a');

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
          title: const Text('My Orders')),
      body: BlocBuilder<OrderHistoryBloc, OrderHistoryState>(
        bloc: _bloc,
        builder: (context, state) {
          if (state is OrderHistoryLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is OrderHistoryError) {
            return Center(child: Text(state.message));
          }
          final orders = (state as OrderHistoryLoaded).orders;
          if (orders.isEmpty) return const Center(child: Text('No orders yet'));

          return ListView.separated(
            itemCount: orders.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final o = orders[i];
              return ListTile(
                title: Text(o.restaurantName),
                subtitle: Text('${o.items.length} items • ${df.format(o.createdAt)}'),
                trailing: Text('₹${o.total.toStringAsFixed(0)}'),
              );
            },
          );
        },
      ),
    );
  }
}
