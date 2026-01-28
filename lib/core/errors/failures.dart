import 'package:equatable/equatable.dart';

/// Base class for all failures
abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

/// Failure for data operations
class DataFailure extends Failure {
  const DataFailure(super.message);
}

/// Failure for network operations
class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

/// Failure for cache operations
class CacheFailure extends Failure {
  const CacheFailure(super.message);
}
