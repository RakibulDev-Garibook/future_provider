import 'dart:convert';

import 'package:future_provider_practice/core/app_urls.dart';
import 'package:http/http.dart' as http;

/// HTTP client for the DummyJSON users API.
class DummyApiClient {
  DummyApiClient({http.Client? httpClient})
      : _httpClient = httpClient ?? http.Client();

  final http.Client _httpClient;

  Future<List<Map<String, dynamic>>> getUsers() async {
    final uri = Uri.parse(AppUrls.users);
    final response = await _httpClient.get(uri);
    if (response.statusCode != 200) {
      throw Exception('HTTP ${response.statusCode}: Failed to load users');
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    return (decoded['users'] as List<dynamic>).cast<Map<String, dynamic>>();
  }

  Future<Map<String, dynamic>> getUserById(int userId) async {
    final uri = Uri.parse(AppUrls.userById(userId));
    final response = await _httpClient.get(uri);
    if (response.statusCode != 200) {
      throw Exception('HTTP ${response.statusCode}: Failed to load user $userId');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}
