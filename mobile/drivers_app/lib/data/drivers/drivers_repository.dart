import '../../domain/models.dart';
import '../api/drivers_api.dart';
import '../mappers/failure_mapper.dart';

/// The drivers, as the screen sees them.
class DriversRepository {
  const DriversRepository(this._api);

  final DriversApi _api;

  Future<List<Driver>> drivers() => guardFailures(() async {
    final entries = await _api.drivers();
    return [for (final entry in entries) entry.toModel()];
  });

  Future<Driver> create({required String name, required String phone}) =>
      guardFailures(() async {
        final entry = await _api.create(name: name, phone: phone);
        return entry.toModel();
      });

  Future<Driver> setStatus(int id, DriverStatus status) =>
      guardFailures(() async {
        final entry = await _api.setStatus(id, status);
        return entry.toModel();
      });

  Future<void> delete(int id) => guardFailures(() => _api.delete(id));
}
