class AppConfig {
  const AppConfig._();

  static const String appName = 'ALL IN';
  static const String churchName = 'Ministério All In';
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:8080',
  );
  static const String keycloakRealm = String.fromEnvironment(
    'KEYCLOAK_REALM',
    defaultValue: 'all-in',
  );
  static const String keycloakClientId = String.fromEnvironment(
    'KEYCLOAK_CLIENT_ID',
    defaultValue: 'all-in-mobile',
  );
  static const String keycloakBaseUrlOverride = String.fromEnvironment(
    'KEYCLOAK_BASE_URL',
    defaultValue: '',
  );
  static const Duration mockDelay = Duration(milliseconds: 400);

  static String get keycloakBaseUrl {
    if (keycloakBaseUrlOverride.isNotEmpty) {
      return _removeTrailingSlash(keycloakBaseUrlOverride);
    }

    final apiUri = Uri.parse(apiBaseUrl);
    return Uri(
      scheme: apiUri.scheme,
      host: apiUri.host,
      port: 8090,
    ).toString();
  }

  static String get keycloakTokenUrl {
    return '$keycloakBaseUrl/realms/$keycloakRealm/protocol/openid-connect/token';
  }

  static String _removeTrailingSlash(String value) {
    return value.endsWith('/') ? value.substring(0, value.length - 1) : value;
  }
}
