import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'app_router.dart';
import 'data/repository/auth_repository.dart';
import 'data/repository/cart_repository.dart';
import 'data/repository/menu_repository.dart';
import 'data/repository/order_repository.dart';
import 'data/repository/retaurant_repository.dart';
import 'presentation/themes/app_theme.dart';
import 'bloc/auth/auth_bloc.dart';
import 'bloc/cart/cart_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ZomatoUserApp());
}

class ZomatoUserApp extends StatelessWidget {
  const ZomatoUserApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepository = AuthRepository();
    final restaurantRepository = RestaurantRepository();
    final menuRepository = MenuRepository();
    final cartRepository = CartRepository();
    final orderRepository = OrderRepository();

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: authRepository),
        RepositoryProvider.value(value: restaurantRepository),
        RepositoryProvider.value(value: menuRepository),
        RepositoryProvider.value(value: cartRepository),
        RepositoryProvider.value(value: orderRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => AuthBloc(authRepository)),
          BlocProvider(create: (_) => CartBloc(cartRepository)),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Mini Zomato',
          theme: buildAppTheme(),
          onGenerateRoute: AppRouter.onGenerateRoute,
          initialRoute: AppRouter.splash,
        ),
      ),
    );
  }
}
