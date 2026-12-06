sealed class Result<T> {
  const Result();
}

final class Success<T> extends Result<T> {
  final T data;

  const Success({required this.data});
}

final class Failure<T> extends Result<T> {
  final String messageError;

  const Failure({required this.messageError});
}
