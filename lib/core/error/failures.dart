/// Base failure class
abstract class Failure {
  final String message;
  const Failure({required this.message});

  @override
  String toString() => message;
}

/// Server-related failures
class ServerFailure extends Failure {
  const ServerFailure({super.message = 'Server error'});
}

/// Cache-related failures
class CacheFailure extends Failure {
  const CacheFailure({super.message = 'Cache error'});
}

/// Network-related failures
class NetworkFailure extends Failure {
  const NetworkFailure({super.message = 'Network error'});
}

/// Validation failures
class ValidationFailure extends Failure {
  const ValidationFailure({super.message = 'Validation error'});
}

/// Offline failures
class OfflineFailure extends Failure {
  const OfflineFailure({super.message = 'No internet connection'});
}

class MapFailure extends Failure {
  MapFailure({required super.message});
}

class PaymentFailure extends Failure {
  PaymentFailure({required super.message});
}
