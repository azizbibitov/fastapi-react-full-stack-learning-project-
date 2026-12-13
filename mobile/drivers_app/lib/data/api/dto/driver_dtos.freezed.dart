// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'driver_dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DriverDto {

 int get id; String get name; String get phone; String get status;
/// Create a copy of DriverDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DriverDtoCopyWith<DriverDto> get copyWith => _$DriverDtoCopyWithImpl<DriverDto>(this as DriverDto, _$identity);

  /// Serializes this DriverDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DriverDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DriverDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DriverDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.phone,_this.status);
}

@override
String toString() {
  final _this = this as DriverDto;
  return 'DriverDto(id: ${_this.id}, name: ${_this.name}, phone: ${_this.phone}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $DriverDtoCopyWith<$Res>  {
  factory $DriverDtoCopyWith(DriverDto value, $Res Function(DriverDto) _then) = _$DriverDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, String phone, String status
});




}
/// @nodoc
class _$DriverDtoCopyWithImpl<$Res>
    implements $DriverDtoCopyWith<$Res> {
  _$DriverDtoCopyWithImpl(this._self, this._then);

  final DriverDto _self;
  final $Res Function(DriverDto) _then;

/// Create a copy of DriverDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? phone = null,Object? status = null,}) {
  return _then(DriverDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DriverDto].
extension DriverDtoPatterns on DriverDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DriverDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DriverDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DriverDto value)  $default,){
final _that = this;
switch (_that) {
case _DriverDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DriverDto value)?  $default,){
final _that = this;
switch (_that) {
case _DriverDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String phone,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DriverDto() when $default != null:
return $default(_that.id,_that.name,_that.phone,_that.status);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String phone,  String status)  $default,) {final _that = this;
switch (_that) {
case _DriverDto():
return $default(_that.id,_that.name,_that.phone,_that.status);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String phone,  String status)?  $default,) {final _that = this;
switch (_that) {
case _DriverDto() when $default != null:
return $default(_that.id,_that.name,_that.phone,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DriverDto extends DriverDto {
  const _DriverDto({this.id = 0, this.name = '', this.phone = '', this.status = ''}): super._();
  factory _DriverDto.fromJson(Map<String, dynamic> json) => _$DriverDtoFromJson(json);

@override@JsonKey() final  int id;
@override@JsonKey() final  String name;
@override@JsonKey() final  String phone;
@override@JsonKey() final  String status;

/// Create a copy of DriverDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DriverDtoCopyWith<_DriverDto> get copyWith => __$DriverDtoCopyWithImpl<_DriverDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DriverDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DriverDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,phone,status);
}

@override
String toString() {
    return 'DriverDto(id: $id, name: $name, phone: $phone, status: $status)';
}


}

/// @nodoc
abstract mixin class _$DriverDtoCopyWith<$Res> implements $DriverDtoCopyWith<$Res> {
  factory _$DriverDtoCopyWith(_DriverDto value, $Res Function(_DriverDto) _then) = __$DriverDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String phone, String status
});




}
/// @nodoc
class __$DriverDtoCopyWithImpl<$Res>
    implements _$DriverDtoCopyWith<$Res> {
  __$DriverDtoCopyWithImpl(this._self, this._then);

  final _DriverDto _self;
  final $Res Function(_DriverDto) _then;

/// Create a copy of DriverDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? phone = null,Object? status = null,}) {
  return _then(_DriverDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
