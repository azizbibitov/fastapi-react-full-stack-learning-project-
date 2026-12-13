import '../../domain/models.dart';
import 'api_client.dart';
import 'app_api_paths.dart';
import 'dto/driver_dtos.dart';
import 'json.dart';

/// `/api/v1/drivers`, one method per endpoint.
class DriversApi {
  const DriversApi(this._client);

  final ApiClient _client;

  Future<List<DriverDto>> drivers() async {
    final body = await _client.get(AppApiPaths.drivers);
    return [for (final entry in asList(body)) DriverDto.fromJson(asMap(entry))];
  }

  Future<DriverDto> create({
    required String name,
    required String phone,
  }) async {
    final body = await _client.post(
      AppApiPaths.drivers,
      body: {'name': name, 'phone': phone},
    );
    return DriverDto.fromJson(asMap(body));
  }

  Future<DriverDto> setStatus(int id, DriverStatus status) async {
    final body = await _client.patch(
      AppApiPaths.driver(id),
      body: {'status': status.wire},
    );
    return DriverDto.fromJson(asMap(body));
  }

  Future<void> delete(int id) => _client.delete(AppApiPaths.driver(id));
}
