/// Base class for all domain failures in Trackticle.
abstract class Failure {
  const Failure(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

/// Failure representing a local storage or cache error.
class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Erreur de stockage local.']);
}

/// Failure representing invalid input or business rule validation.
class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

/// Failure representing an unexpected error.
class UnexpectedFailure extends Failure {
  const UnexpectedFailure([super.message = 'Une erreur inattendue est survenue.']);
}

