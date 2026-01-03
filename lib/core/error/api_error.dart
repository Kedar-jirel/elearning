class ApiError {
  final String message;
  final int? statusCode;
  final dynamic data;

  ApiError({required this.message, this.statusCode, this.data});

  @override
  String toString() => 'ApiError(message: $message, statusCode: $statusCode)';
}

class NetworkException implements Exception {
  final String message;
  NetworkException(this.message);
}
