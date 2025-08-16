import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/restaurant_model.dart';
import '../../bloc/menu/menu_bloc.dart';
import '../../bloc/cart/cart_bloc.dart';
import '../../data/repository/menu_repository.dart';
import '../widgets/menu_item_card.dart';
import '../../app_router.dart';

class RestaurantDetailScreen extends StatefulWidget {
  final RestaurantModel restaurant;
  const RestaurantDetailScreen({super.key, required this.restaurant});

  @override
  State<RestaurantDetailScreen> createState() => _RestaurantDetailScreenState();
}

class _RestaurantDetailScreenState extends State<RestaurantDetailScreen> {
  late final MenuBloc _menuBloc;

  @override
  void initState() {
    super.initState();
    _menuBloc = MenuBloc(context.read<MenuRepository>())
      ..add(FetchMenu(widget.restaurant.id));
  }

  @override
  void dispose() {
    _menuBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.restaurant;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(r.name)),
      body: Stack(
        children: [
          ListView(
            children: [
              CachedNetworkImage(
                imageUrl: r.imageUrl, height: 180, fit: BoxFit.cover,
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Chip(label: Text(r.rating.toString())),
                      const SizedBox(width: 8),
                      Chip(label: Text(r.cuisine)),
                      const SizedBox(width: 8),
                      Chip(label: Text('${r.deliveryTimeMins} mins')),
                    ]),
                    const SizedBox(height: 8),
                    Text(r.address, style: Theme.of(context).textTheme.bodyMedium),
                    const SizedBox(height: 16),
                    Text('Menu', style: Theme.of(context).textTheme.titleLarge),
                  ],
                ),
              ),
              BlocBuilder<MenuBloc, MenuState>(
                bloc: _menuBloc,
                builder: (context, state) {
                  if (state is MenuLoading) {
                    return const Center(child: Padding(
                        padding: EdgeInsets.all(24), child: CircularProgressIndicator()));
                  }
                  if (state is MenuError) {
                    return Center(child: Text(state.message));
                  }
                  final items = (state as MenuLoaded).items;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      children: items.map((m) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: MenuItemCard(
                          item: m,
                          onAdd: () => context.read<CartBloc>().add(CartAddItem(m)),
                          onRemove: () => context.read<CartBloc>().add(CartRemoveItem(m)),
                        ),
                      )).toList(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 100),
            ],
          ),
          // Sticky cart CTA
          Positioned(
            left: 16, right: 16, bottom: 16,
            child: BlocBuilder<CartBloc, CartState>(
              builder: (context, state) {
                final s = state as CartUpdated;
                if (s.items.isEmpty) return const SizedBox.shrink();
                return ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRouter.cart);
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${s.items.length} item(s)'),
                      Text('₹${s.total.toStringAsFixed(0)} | View cart'),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
