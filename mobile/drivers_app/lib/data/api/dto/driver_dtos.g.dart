// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'driver_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DriverDto _$DriverDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_DriverDto', json, ($checkedConvert) {
      final val = _DriverDto(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt() ?? 0),
        name: $checkedConvert('name', (v) => v as String? ?? ''),
        phone: $checkedConvert('phone', (v) => v as String? ?? ''),
        status: $checkedConvert('status', (v) => v as String? ?? ''),
      );
      return val;
    });

Map<String, dynamic> _$DriverDtoToJson(_DriverDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'phone': instance.phone,
      'status': instance.status,
    };
