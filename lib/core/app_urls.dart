/// Centralized API endpoints for the DummyJSON users API.
abstract final class AppUrls {
  static const String baseUrl = 'https://dummyjson.com';

  /// Fetches the first 20 users.
  static const String users = '$baseUrl/users?limit=20';

  /// Fetches details for a single user by [id].
  static String userById(int id) => '$baseUrl/users/$id';
}
