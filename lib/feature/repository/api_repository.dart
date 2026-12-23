import 'package:future_provider_practice/core/api_client.dart';
import 'package:future_provider_practice/feature/model/user_model.dart';

class DummyApiRepository {
  DummyApiRepository(this._client);

  final DummyApiClient _client;

  Future<List<DummyUser>> fetchUsers() async {
    final list = await _client.getUsers();
    return list.map(DummyUser.fromJson).toList();
  }

  Future<DummyUser> fetchUserById(int userId) async {
    final json = await _client.getUserById(userId);
    return DummyUser.fromJson(json);
  }
}
