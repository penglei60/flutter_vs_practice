/// http_client.dart
class HttpClient {
  HttpClient._();

  static final HttpClient _instance = HttpClient._();
  factory HttpClient() => _instance;
}
