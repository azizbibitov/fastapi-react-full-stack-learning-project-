import '../domain/driver.dart';
import 'api_client.dart';

/// `/api/v1/drivers`, one method per endpoint.
class DriversApi {
  const DriversApi(this._client);

  final ApiClient _client;

  Future<List<Driver>> drivers() async {
    final body = await _client.get('/drivers') as List;
    return [
      for (final json in body) Driver.fromJson(json as Map<String, Object?>),
    ];
  }

  Future<void> create(String name, String phone) async {
    await _client.post('/drivers', {'name': name, 'phone': phone});
  }

  Future<void> setActive(int id, bool active) async {
    await _client.patch('/drivers/$id', {
      'status': active ? 'active' : 'inactive',
    });
  }

  Future<void> delete(int id) async {
    await _client.delete('/drivers/$id');
  }
}
