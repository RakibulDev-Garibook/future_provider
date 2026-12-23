class AppUrls {
  static const String baseUrl = 'https://dummyjson.com';

  /// First 20 users.
  static const String users = '$baseUrl/users?limit=20';

  /// Details for a single user by [id].
  static String userById(int id) => '$baseUrl/users/$id';
}
