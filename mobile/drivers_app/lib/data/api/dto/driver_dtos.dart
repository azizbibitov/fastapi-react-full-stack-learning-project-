import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/models.dart';
import '../api_exception.dart';

part 'driver_dtos.freezed.dart';
part 'driver_dtos.g.dart';

/// Wire shape for `GET /drivers`, and the body `POST /drivers` and
/// `PATCH /drivers/{id}` answer with.
///
/// No `created_at`: nothing on the screen shows it.
@freezed
abstract class DriverDto with _$DriverDto {
  const DriverDto._();

  const factory DriverDto({
    @Default(0) int id,
    @Default('') String name,
    @Default('') String phone,
    @Default('') String status,
  }) = _DriverDto;

  factory DriverDto.fromJson(Map<String, dynamic> json) =>
      _$DriverDtoFromJson(json);

  /// A status outside the backend's two is a contract drift, reported as a
  /// malformed response rather than guessed at.
  Driver toModel() => Driver(
    id: id,
    name: name.trim(),
    phone: phone.trim(),
    status:
        DriverStatus.fromWire(status) ??
        (throw const MalformedResponseException()),
  );
}
