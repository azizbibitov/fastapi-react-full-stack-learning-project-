import '../../../core/state/form_controller.dart';
import '../../../core/state/submission.dart';
import '../../../data/drivers/drivers_repository.dart';
import '../../../domain/models.dart';
import 'drivers_state.dart';

/// The drivers screen's state.
class DriversController extends FormController {
  DriversController(this._drivers);

  final DriversRepository _drivers;

  List<Driver>? _entries;

  /// The one value the screen renders from.
  ///
  /// A reload holds on to what is already on screen, so entries outrank a
  /// running request; a failure only shows when there is nothing to show
  /// instead.
  DriversState get state {
    final entries = _entries;
    if (entries != null) return DriversLoaded(entries);

    final failure = submission.failure;
    return failure == null ? const DriversLoading() : DriversFailed(failure);
  }

  Future<void> load() => run(() async {
    _entries = await _drivers.drivers();
    return const SubmissionSucceeded();
  });

  Future<void> add(String name, String phone) =>
      _change(() => _drivers.create(name: name.trim(), phone: phone.trim()));

  Future<void> toggle(Driver driver) => _change(
    () => _drivers.setStatus(
      driver.id,
      driver.status == DriverStatus.active
          ? DriverStatus.inactive
          : DriverStatus.active,
    ),
  );

  Future<void> remove(Driver driver) =>
      _change(() => _drivers.delete(driver.id));

  /// Every change: call the server, then re-read the list (the web page does
  /// the same).
  Future<void> _change(Future<Object?> Function() change) => run(() async {
    await change();
    _entries = await _drivers.drivers();
    return const SubmissionSucceeded();
  });
}
