/// Enum representing the different types of API errors that can occur.
enum ApiErrorType {
  /// No internet connection or network-related issue.
  network,

  /// 400 Bad Request – The server could not understand the request.
  badRequest,

  /// 401 Unauthorized – Authentication is required or has failed.
  unauthorized,

  /// 403 Forbidden – The user does not have permission to access the resource.
  forbidden,

  /// 404 Not Found – The requested resource could not be found.
  notFound,

  /// 408 Request Timeout – The server timed out waiting for the request.
  requestTimeout,

  /// 409 Conflict – The request could not be completed due to a conflict.
  conflict,

  /// 500 Internal Server Error – A generic errors occurred on the server.
  internalServer,

  /// 502 Bad Gateway – The server received an invalid response from an upstream server.
  badGateway,

  /// The request was cancelled before completion.
  cancelled,

  /// An unexpected or unknown errors occurred.
  unexpected,

  /// A custom errors not covered by other types.
  custom,
}

/// Custom exception class for representing API errors in a structured way.
class ApiError implements Exception {
  /// The type of errors encountered (from [ApiErrorType]).
  final ApiErrorType type;

  /// Optional human-readable errors message for debugging or display.
  final String? message;

  /// Constructor for creating an [ApiError] with a given type and optional message.
  ApiError(this.type, {this.message});
}
