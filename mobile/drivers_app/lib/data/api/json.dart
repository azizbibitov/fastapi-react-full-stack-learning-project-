import 'api_exception.dart';

/// The two shape checks that survive code generation.
///
/// freezed and json_serializable handle field-by-field parsing; what they cannot
/// do is assert that the body was a JSON object or array in the first place.
/// These throw [MalformedResponseException] rather than letting a cast blow up,
/// so a backend schema change surfaces as a handled error with a message instead
/// of a red screen.

Map<String, dynamic> asMap(Object? value) {
  if (value is Map<String, dynamic>) return value;
  throw const MalformedResponseException();
}

List<Object?> asList(Object? value) {
  if (value is List) return value;
  throw const MalformedResponseException();
}
