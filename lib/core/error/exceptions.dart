// core/error/exceptions.dart
class ServerException implements Exception {
  final String message;
  const ServerException(this.message);
  @override
  String toString() => 'ServerException: $message';
}

class NoInternetException implements Exception {
  final String message;
  const NoInternetException(this.message);
  @override
  String toString() => 'NoInternetException: $message';
}
