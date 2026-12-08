/// Base contract for Clean Architecture use cases.
abstract class UseCase<TResult, TParams> {
  Future<TResult> call(TParams params);
}

/// Parameter placeholder for use cases that require no arguments.
class NoParams {
  const NoParams();
}

