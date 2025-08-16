import '../models/restaurant_model.dart';
import '../models/menu_item_model.dart';

class MockDataProvider {
  // Zomato-like hero images & cuisines
  static final restaurants = <RestaurantModel>[
    RestaurantModel(
      id: 'r1',
      name: 'Spice Affair',
      imageUrl: 'https://images.pexels.com/photos/70497/pexels-photo-70497.jpeg',
      rating: 4.4,
      cuisine: 'North Indian, Biryani',
      address: 'Connaught Place, New Delhi',
      deliveryTimeMins: 28,
    ),
    RestaurantModel(
      id: 'r2',
      name: 'Sushi & Co.',
      imageUrl: 'https://images.pexels.com/photos/2098085/pexels-photo-2098085.jpeg',
      rating: 4.6,
      cuisine: 'Japanese, Sushi',
      address: 'Bandra, Mumbai',
      deliveryTimeMins: 34,
    ),
    RestaurantModel(
      id: 'r3',
      name: 'Pizza Napoli',
      imageUrl: 'https://images.pexels.com/photos/825661/pexels-photo-825661.jpeg',
      rating: 4.2,
      cuisine: 'Pizza, Italian',
      address: 'Kalyan Nagar, Bengaluru',
      deliveryTimeMins: 22,
    ),
  ];

  static final menu = <MenuItemModel>[
    // r1
    MenuItemModel(
        id: 'm1', restaurantId: 'r1', name: 'Butter Chicken',
        description: 'Creamy tomato gravy, tender chicken',
        price: 299, imageUrl: 'https://images.pexels.com/photos/972598/pexels-photo-972598.jpeg', veg: false),
    MenuItemModel(
        id: 'm2', restaurantId: 'r1', name: 'Paneer Tikka',
        description: 'Tandoor grilled cottage cheese',
        price: 249, imageUrl: 'https://images.pexels.com/photos/1437267/pexels-photo-1437267.jpeg', veg: true),
    // r2
    MenuItemModel(
        id: 'm3', restaurantId: 'r2', name: 'Salmon Nigiri',
        description: 'Hand-pressed rice with salmon',
        price: 349, imageUrl: 'https://images.pexels.com/photos/3296273/pexels-photo-3296273.jpeg', veg: false),
    MenuItemModel(
        id: 'm4', restaurantId: 'r2', name: 'Veg California Roll',
        description: 'Avocado, cucumber, carrot',
        price: 279, imageUrl: 'https://images.pexels.com/photos/357756/pexels-photo-357756.jpeg', veg: true),
    // r3
    MenuItemModel(
        id: 'm5', restaurantId: 'r3', name: 'Margherita',
        description: 'Tomato, mozzarella, basil',
        price: 229, imageUrl: 'https://images.pexels.com/photos/1596882/pexels-photo-1596882.jpeg', veg: true),
    MenuItemModel(
        id: 'm6', restaurantId: 'r3', name: 'Pepperoni',
        description: 'Spicy pepperoni slices',
        price: 269, imageUrl: 'https://images.pexels.com/photos/4109083/pexels-photo-4109083.jpeg', veg: false),
  ];
}
