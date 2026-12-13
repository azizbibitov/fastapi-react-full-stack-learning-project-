import 'package:flutter/foundation.dart' show immutable;

import '../../../domain/failure.dart';
import '../../../domain/models.dart';

/// What the drivers screen has to render.
///
/// One value rather than a `busy` / `entries == null` / `submission.failure`
/// triple, which could describe states that cannot happen — loaded *and* still
/// loading, failed *and* holding entries — and left the screen deciding which
/// property to test first. A sealed type makes those unrepresentable and lets
/// the screen switch over exactly the cases that exist.
@immutable
sealed class DriversState {
  const DriversState();
}

/// The first request is still open. Only ever the first: a reload keeps the
/// drivers already on screen rather than emptying it.
final class DriversLoading extends DriversState {
  const DriversLoading();
}

/// Loaded. [drivers] is empty when nobody has been added yet.
final class DriversLoaded extends DriversState {
  const DriversLoaded(this.drivers);

  final List<Driver> drivers;

  bool get isEmpty => drivers.isEmpty;
}

final class DriversFailed extends DriversState {
  const DriversFailed(this.failure);

  final AppFailure failure;
}
