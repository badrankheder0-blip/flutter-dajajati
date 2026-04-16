import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:dajajati/app/core/translation/app_strings.dart';

import '../http/api_error.dart';
import '../http/dio_client.dart';

/// A mixin that simplifies API call execution by handling:
/// - Dio/network exceptions
/// - Custom [ApiError] exceptions
/// - Error reporting (Crashlytics in release mode, print in debug mode)
/// - Custom errors handling
/// - Optional cleanup with a callback after execution
mixin ApiHelperMixin {
  /// Executes an async API call and handles different types of exceptions uniformly.
  ///
  /// [action] is the async function representing the API call.
  /// [errorHandler] is an optional callback that receives a parsed [ApiError].
  /// [after] is an optional callback that runs after the API call or errors handling completes.
  Future executeApi({
    required Future Function() action,
    dynamic Function(ApiError error)? errorHandler,
    void Function()? after,
  }) async {
    try {
      // Attempt to execute the given API call.
      return await action();
    } on DioException catch (error) {
      // If a DioException occurs, handle and convert it to ApiError.
      final apiError = DioClient.handleDioError(error);
      _handleApiError(apiError, errorHandler);
    } on ApiError catch (error) {
      // Catch manually thrown custom ApiError exceptions.
      _handleApiError(error, errorHandler);
    } catch (error, stack) {
      log(error.toString());
      log(stack.toString());
      // Forward the unexpected errors to the handler as an ApiError.
      if (errorHandler != null) {
        errorHandler(
          ApiError(
            ApiErrorType.unexpected,
            message: kDebugMode
                ? stack.toString()
                : AppStrings.errorsUnknown.tr,
          ),
        );
      }
      return false;
    } finally {
      // Always call the 'after' callback if provided.
      if (after != null) after();
    }
  }

  /// Internal helper to process an [ApiError] and invoke the errors handler if needed.
  ///
  /// Automatically triggers logout or re-authentication flow for unauthorized/forbidden errors.
  void _handleApiError(ApiError error, void Function(ApiError)? errorHandler) {
    if (error.type == ApiErrorType.unauthorized ||
        error.type == ApiErrorType.forbidden) {
      if (errorHandler != null && error.type != ApiErrorType.cancelled) {
        errorHandler(error);
      }
      return;
    }

    // Call the custom errors handler if provided (unless the request was cancelled).
    if (errorHandler != null && error.type != ApiErrorType.cancelled) {
      errorHandler(error);
    }
  }
}
