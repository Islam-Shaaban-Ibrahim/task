class Result<T> {
  final T? _data;
  final String? _error;

  const Result._(this._data, this._error);

  factory Result.success(T? data) => Result._(data, null);
  factory Result.failure(String error) {
    return Result._(null, error);
  }

  bool get isSuccess => _data != null;
  bool get isFailure => _error != null;

  T? get data => _data;
  String? get error => _error;

  void when(Function(String error) onFailure, Function(T data) onSuccess) {
    if (isSuccess && _data != null) {
      onSuccess(_data as T);
    } else {
      onFailure(_error ?? "Unknown error");
    }
  }
}
