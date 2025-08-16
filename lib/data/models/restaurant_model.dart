class RestaurantModel {
  final String id;
  final String name;
  final String imageUrl;
  final double rating;
  final String cuisine;
  final String address;
  final int deliveryTimeMins;

  RestaurantModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.cuisine,
    required this.address,
    required this.deliveryTimeMins,
  });
}
