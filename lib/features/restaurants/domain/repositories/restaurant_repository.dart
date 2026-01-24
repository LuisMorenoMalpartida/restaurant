abstract class RestaurantRepository {
  Future<void> createRestaurant({
    required String name,
    required String note,
    required String photoPath,
    required double lat,
    required double lng,
  });

  Future<List<dynamic>> getAllRestaurants();

  Future<void> deleteRestaurant(int id);
}
