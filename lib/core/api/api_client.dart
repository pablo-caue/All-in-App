class ApiEndpoints {
  const ApiEndpoints._();

  static const String login = '/auth/login';
  static const String me = '/me';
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
  const ApiClient();

  Future<Map<String, Object?>> get(String endpoint) {
    throw const ApiException('API real ainda não implementada.');
  }
}
