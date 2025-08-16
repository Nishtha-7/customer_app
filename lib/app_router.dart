import 'package:customers_zomato_app/presentation/screens/retaurant_detail_screen.dart';
import 'package:flutter/material.dart';
import 'presentation/screens/splash_screen.dart';
import 'presentation/screens/login_screen.dart';
import 'presentation/screens/signup_screen.dart';
import 'presentation/screens/home_screen.dart';
import 'presentation/screens/cart_screen.dart';
import 'presentation/screens/order_confirmation_screen.dart';
import 'presentation/screens/order_history_screen.dart';
import 'data/models/restaurant_model.dart';

class AppRouter {
  static const splash = '/';
  static const login = '/login';
  static const signup = '/signup';
  static const home = '/home';
  static const restaurantDetail = '/restaurant';
  static const cart = '/cart';
  static const orderConfirmation = '/order-confirmation';
  static const orderHistory = '/orders';

  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case signup:
        return MaterialPageRoute(builder: (_) => const SignupScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case restaurantDetail:
        final restaurant = settings.arguments as RestaurantModel;
        return MaterialPageRoute(
          builder: (_) => RestaurantDetailScreen(restaurant: restaurant),
        );
      case cart:
        return MaterialPageRoute(builder: (_) => const CartScreen());
      case orderConfirmation:
        return MaterialPageRoute(builder: (_) => const OrderConfirmationScreen());
      case orderHistory:
        return MaterialPageRoute(builder: (_) => const OrderHistoryScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(body: Center(child: Text('Route not found'))),
        );
    }
  }
}
