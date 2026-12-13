import 'package:json_annotation/json_annotation.dart'
    show CheckedFromJsonException;

import '../../core/app_logger.dart';
import '../../domain/failure.dart';
import '../api/api_exception.dart';

/// Transport error to domain failure.
/// The single place HTTP status codes are turned into something a screen is
/// allowed to know about.
AppFailure appFailure(ApiException error) => switch (error) {
  NetworkException() => AppFailure(AppFailureKind.offline, error.message),
  MalformedResponseException() => AppFailure(
    AppFailureKind.malformedResponse,
    error.message,
  ),
  ApiStatusException(:final statusCode) => AppFailure(switch (statusCode) {
    400 || 404 || 422 => AppFailureKind.invalid,
    _ => AppFailureKind.server,
  }, error.message),
};

/// Runs [body], translating any transport error on the way out.
Future<T> guardFailures<T>(Future<T> Function() body) async {
  try {
    return await body();
  } on ApiException catch (error) {
    throw appFailure(error);
  } on CheckedFromJsonException catch (error, stackTrace) {
    AppLogger.error(error, stackTrace, during: 'reading a server response');
    throw appFailure(const MalformedResponseException());
  }
}
