import 'package:freezed_annotation/freezed_annotation.dart';

import '../enums/driver_status.dart';

part 'driver.freezed.dart';

/// One driver on the list.
@freezed
abstract class Driver with _$Driver {
  const factory Driver({
    required int id,
    required String name,
    required String phone,
    required DriverStatus status,
  }) = _Driver;
}
