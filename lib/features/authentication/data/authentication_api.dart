import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../app/config/app_config.dart';
import '../../../core/api/api_client.dart';
import '../../../shared/mock/mock_data.dart';
import '../../../shared/models/app_models.dart';
import '../../../shared/models/enums.dart';

class AuthenticationApi {
  const AuthenticationApi({
    this.client = const ApiClient(),
    http.Client? httpClient,
  }) : _httpClient = httpClient;

  final ApiClient client;
  final http.Client? _httpClient;

  Future<AppUser> login({
    required String username,
    required String password,
  }) async {
    final tokenUri = Uri.parse(AppConfig.keycloakTokenUrl);
    debugPrint('Keycloak token URL: $tokenUri');

    final response = await httpClient.post(
      tokenUri,
      headers: const {'Content-Type': 'application/x-www-form-urlencoded'},
      body: {
        'grant_type': 'password',
        'client_id': AppConfig.keycloakClientId,
        'username': username.trim(),
        'password': password,
      },
    );

    final decoded = _decodeResponse(response.body);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ApiException(_loginErrorMessage(response, decoded));
    }

    if (decoded['access_token'] == null) {
      throw ApiException(
        'Keycloak não retornou access_token. Status ${response.statusCode}: ${response.body}',
      );
    }

    final accessToken = decoded['access_token']?.toString();
    if (accessToken == null || accessToken.isEmpty) {
      throw ApiException(
        'Keycloak retornou access_token vazio. Status ${response.statusCode}: ${response.body}',
      );
    }

    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(AuthSessionKeys.accessToken, accessToken);

    final refreshToken = decoded['refresh_token']?.toString();
    if (refreshToken != null && refreshToken.isNotEmpty) {
      await preferences.setString(AuthSessionKeys.refreshToken, refreshToken);
    }

    final me = await ApiClient(accessToken: accessToken).get(ApiEndpoints.me);
    return _mapUser(me);
  }

  Future<void> registerMember({
    required String cpf,
    required String name,
    required String email,
    required String password,
  }) async {
    await client.post(
      ApiEndpoints.members,
      body: {
        'cpf': cpf,
        'name': name,
        'email': email,
        'password': password,
      },
    );
  }

  Future<void> logout() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(AuthSessionKeys.accessToken);
    await preferences.remove(AuthSessionKeys.refreshToken);
  }

  Future<void> changePassword({
    required String currentPassword,
    required String password,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    final accessToken = preferences.getString(AuthSessionKeys.accessToken);

    if (accessToken == null || accessToken.isEmpty) {
      throw const ApiException('Sessão expirada. Entre novamente.');
    }

    await ApiClient(accessToken: accessToken).put(
      ApiEndpoints.accountPassword,
      body: {
        'currentPassword': currentPassword,
        'password': password,
      },
    );
  }

  http.Client get httpClient => _httpClient ?? http.Client();

  Map<String, Object?> _decodeResponse(String body) {
    if (body.isEmpty) return <String, Object?>{};

    final decoded = jsonDecode(body);
    if (decoded is Map<String, dynamic>) {
      return decoded;
    }

    return {'response': decoded.toString()};
  }

  String _loginErrorMessage(
    http.Response response,
    Map<String, Object?> decoded,
  ) {
    final statusCode = response.statusCode;
    final error = decoded['error']?.toString();
    final description = decoded['error_description']?.toString();
    final location = response.headers['location'];

    if (statusCode >= 300 && statusCode < 400) {
      return 'Keycloak redirecionou o login ($statusCode). Location: ${location ?? 'não informado'}. URL: ${AppConfig.keycloakTokenUrl}';
    }

    if (description != null && description.isNotEmpty) {
      if (description.toLowerCase().contains('invalid user credentials')) {
        return 'CPF/e-mail ou senha inválidos.';
      }
      if (description.toLowerCase().contains('direct access grants disabled')) {
        return 'O client do Keycloak precisa permitir Direct Access Grants.';
      }
      return description;
    }

    if (error != null && error.isNotEmpty) {
      return 'Keycloak recusou o login ($statusCode): $error.';
    }

    return 'Keycloak recusou o login ($statusCode). Resposta: $decoded';
  }

  AppUser _mapUser(Map<String, Object?> data) {
    final groups = (data['groups'] as List<dynamic>? ?? const [])
        .map((group) => group.toString())
        .toList();

    return AppUser(
      id: data['id']?.toString() ?? '',
      churchId: (data['church'] as Map<String, dynamic>?)?['id']?.toString() ??
          MockData.church.id,
      name: data['name']?.toString().trim().isNotEmpty == true
          ? data['name'].toString()
          : 'Membro',
      email: data['email']?.toString() ?? '',
      phone: '',
      avatarUrl: '',
      role: _roleFrom(groups),
      ministries: _ministriesFrom(groups),
      isFirstAccess: false,
      notificationCount: 0,
    );
  }

  UserRole _roleFrom(List<String> groups) {
    if (_hasGroup(groups, '/admin')) return UserRole.admin;
    if (_hasGroup(groups, '/pastor')) return UserRole.pastor;
    if (_hasGroup(groups, '/treasurer')) return UserRole.treasury;
    if (_hasGroup(groups, '/musician')) return UserRole.musician;
    if (groups.any((group) => group.startsWith('/volunteer'))) {
      return UserRole.volunteer;
    }
    if (_hasGroup(groups, '/guest')) return UserRole.visitor;
    return UserRole.member;
  }

  List<String> _ministriesFrom(List<String> groups) {
    final ministries = <String>{};
    for (final group in groups) {
      final parts = group.split('/').where((part) => part.isNotEmpty).toList();
      if (parts.isEmpty) continue;

      if (parts.first == 'volunteer' && parts.length > 1) {
        ministries.add(parts[1]);
        continue;
      }

      ministries.add(switch (parts.first) {
        'member' => 'Membros',
        'musician' => 'Louvor',
        'pastor' => 'Pastoral',
        'treasurer' => 'Tesouraria',
        'admin' => 'Administração',
        'guest' => 'Visitantes',
        _ => parts.first,
      });
    }

    return ministries.isEmpty ? ['Membros'] : ministries.toList();
  }

  bool _hasGroup(List<String> groups, String expected) {
    return groups.any((group) => group == expected || group.startsWith('$expected/'));
  }
}

class AuthSessionKeys {
  const AuthSessionKeys._();

  static const accessToken = 'auth.accessToken';
  static const refreshToken = 'auth.refreshToken';
}
