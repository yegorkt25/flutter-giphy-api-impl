class ApiError {
  final int? statusCode;
  final String message;
  final Object? error;

  const ApiError({required this.message, this.statusCode, this.error});

  @override
  String toString() {
    return 'ApiError(statusCode: $statusCode, message: $message)';
  }
}
