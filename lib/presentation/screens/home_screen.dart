import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/retaurant list/retaurant_list_bloc.dart';
import '../../bloc/retaurant list/retaurant_list_event.dart';
import '../../bloc/retaurant list/retaurant_list_state.dart';
import '../../data/models/restaurant_model.dart';
import '../../app_router.dart';
import '../../data/repository/retaurant_repository.dart';
import '../widgets/restaurant_card.dart';



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final RestaurantListBloc _bloc;
  final _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _bloc = RestaurantListBloc(context.read<RestaurantRepository>())
      ..add(const FetchRestaurants());
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  void _onSearch(String value) {
    _bloc.add(FetchRestaurants(query: value.trim()));
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text('Order food'),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, AppRouter.cart),
            icon: const Icon(Icons.shopping_cart_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          TextField(
            controller: _searchCtrl,
            decoration: InputDecoration(
              hintText: 'Search for “pizza”, “biryani”, “sushi”…',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchCtrl.text.isEmpty
                  ? null
                  : IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _searchCtrl.clear();
                  _onSearch('');
                  setState(() {});
                },
              ),
            ),
            onChanged: (v) { setState(() {}); _onSearch(v); },
          ),
          const SizedBox(height: 12),
          BlocBuilder<RestaurantListBloc, RestaurantListState>(
            bloc: _bloc,
            builder: (context, state) {
              if (state is RestaurantListLoading) {
                return const Center(child: Padding(
                    padding: EdgeInsets.all(24), child: CircularProgressIndicator()));
              }
              if (state is RestaurantListError) {
                return Center(child: Text(state.message));
              }
              final data = (state as RestaurantListLoaded).restaurants;
              if (data.isEmpty) return const Center(child: Text('No restaurants found'));

              return Column(
                children: data.map((r) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: RestaurantCard(
                    restaurant: r,
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRouter.restaurantDetail,
                      arguments: r,
                    ),
                  ),
                )).toList(),
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Orders'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
        currentIndex: 0,
        onTap: (i) {
          if (i == 1) Navigator.pushNamed(context, AppRouter.orderHistory);
        },
      ),
    );
  }
}
