/// Whether a driver is working.
///
/// The backend's full set is `drivers/models.py::DriverStatus`.
enum DriverStatus {
  active('active'),
  inactive('inactive');

  const DriverStatus(this.wire);

  /// The value the API sends. Protocol, not copy — never translated.
  final String wire;

  static DriverStatus? fromWire(String? value) =>
      values.where((status) => status.wire == value).firstOrNull;
}
