import 'dart:async' show TimeoutException;
import 'dart:convert' show jsonDecode, jsonEncode;
import 'dart:io' show SocketException;

import 'package:http/http.dart' as http;

import 'api_exception.dart';
import 'app_query_params.dart';

/// The single HTTP entry point. Owns JSON
/// encoding and error mapping; knows nothing about individual endpoints.
class ApiClient {
  ApiClient({
    required String baseUrl,
    http.Client? httpClient,
    this.timeout = AppRequestTimeout.standard,
  }) : _baseUrl = baseUrl.endsWith('/')
           ? baseUrl.substring(0, baseUrl.length - 1)
           : baseUrl,
       _http = httpClient ?? http.Client();

  final String _baseUrl;
  final http.Client _http;
  final Duration timeout;

  String get baseUrl => _baseUrl;

  Future<Object?> get(String path) => _send('GET', path);

  Future<Object?> post(String path, {Object? body}) =>
      _send('POST', path, body: body);

  /// A partial update. The caller decides what goes in [body]; the endpoint
  /// treats an absent key as "leave it alone", so sending a field is itself the
  /// instruction to change it.
  Future<Object?> patch(String path, {Object? body}) =>
      _send('PATCH', path, body: body);

  Future<Object?> delete(String path) => _send('DELETE', path);

  void close() => _http.close();

  Future<Object?> _send(String method, String path, {Object? body}) async {
    final request = http.Request(method, Uri.parse('$_baseUrl$path'))
      ..headers['Accept'] = 'application/json';
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    return _decode(await _dispatch(request));
  }

  Future<http.Response> _dispatch(http.BaseRequest request) async {
    try {
      final streamed = await _http.send(request).timeout(timeout);
      return await http.Response.fromStream(streamed);
    } on TimeoutException {
      throw const NetworkException('The server took too long to respond.');
    } on SocketException {
      throw const NetworkException();
    } on http.ClientException {
      throw const NetworkException();
    }
  }

  Object? _decode(http.Response response) {
    Object? body;
    if (response.body.isNotEmpty) {
      try {
        body = jsonDecode(response.body);
      } on FormatException {
        // An HTML error page or a proxy's plain-text body: nothing to read, but
        // the status still tells the caller what happened.
        if (response.statusCode < 400) throw const MalformedResponseException();
      }
    }

    if (response.statusCode >= 400) {
      throw apiStatusException(response.statusCode, body);
    }
    return body;
  }
}
