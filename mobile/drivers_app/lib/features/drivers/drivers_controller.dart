import 'package:flutter/foundation.dart';

import '../../data/api_client.dart';
import '../../data/drivers_api.dart';
import '../../domain/driver.dart';

/// The drivers list. The screen redraws on every `notifyListeners()`.
class DriversController extends ChangeNotifier {
  DriversController(this._api);

  final DriversApi _api;

  /// `null` until the first load succeeds.
  List<Driver>? drivers;

  /// The last failure's message, `null` after a success.
  String? error;

  Future<void> load() => _run(() async {});

  Future<void> add(String name, String phone) =>
      _run(() => _api.create(name.trim(), phone.trim()));

  Future<void> toggle(Driver driver) =>
      _run(() => _api.setActive(driver.id, !driver.isActive));

  Future<void> remove(Driver driver) => _run(() => _api.delete(driver.id));

  /// Makes the change, then re-reads the list from the server.
  Future<void> _run(Future<void> Function() change) async {
    try {
      await change();
      drivers = await _api.drivers();
      error = null;
    } on ApiException catch (failure) {
      error = failure.message;
    } catch (_) {
      error = 'Something went wrong. Please try again.';
    }
    notifyListeners();
  }
}
