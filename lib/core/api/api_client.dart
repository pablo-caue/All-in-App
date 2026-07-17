import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../app/config/app_config.dart';

class ApiEndpoints {
  const ApiEndpoints._();

  static const String login = '/auth/login';
  static const String me = '/me';
  static const String members = '/members';
  static const String accountPassword = '/account/password';
  static const String notices = '/notices';
  static const String events = '/events';
  static const String canteenProducts = '/canteen/products';
  static const String canteenOrders = '/canteen/orders';
  static const String offerings = '/offerings';
  static const String prayers = '/prayers';
  static const String mySchedules = '/schedules/me';
  static const String repertoire = '/repertoire';
  static const String leadershipDashboard = '/leadership/dashboard';
}

class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

class ApiClient {
  const ApiClient({
    http.Client? httpClient,
    String? baseUrl,
    String? accessToken,
  })  : _httpClient = httpClient,
        _baseUrl = baseUrl ?? AppConfig.apiBaseUrl,
        _accessToken = accessToken;

  final http.Client? _httpClient;
  final String _baseUrl;
  final String? _accessToken;

  Future<Map<String, Object?>> get(String endpoint) async {
    final response = await client.get(_uri(endpoint), headers: _headers());
    return _decode(response);
  }

  Future<Map<String, Object?>> post(
    String endpoint, {
    required Map<String, Object?> body,
  }) async {
    final response = await client.post(
      _uri(endpoint),
      headers: _headers(),
      body: jsonEncode(body),
    );
    return _decode(response);
  }

  Future<Map<String, Object?>> put(
    String endpoint, {
    required Map<String, Object?> body,
  }) async {
    final response = await client.put(
      _uri(endpoint),
      headers: _headers(),
      body: jsonEncode(body),
    );
    return _decode(response);
  }

  http.Client get client => _httpClient ?? http.Client();

  Uri _uri(String endpoint) => Uri.parse('$_baseUrl$endpoint');

  Map<String, String> _headers() {
    return {
      'Content-Type': 'application/json',
      if (_accessToken != null) 'Authorization': 'Bearer $_accessToken',
    };
  }

  Map<String, Object?> _decode(http.Response response) {
    final decoded = response.body.isEmpty
        ? <String, Object?>{}
        : jsonDecode(response.body) as Map<String, Object?>;

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return decoded;
    }

    throw ApiException(
      decoded['message']?.toString() ??
          'Erro ao chamar API (${response.statusCode}).',
    );
  }
}
