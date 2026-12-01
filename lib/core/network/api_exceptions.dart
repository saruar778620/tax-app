import 'dart:io';

import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final String? errorCode;

  const ApiException({
    required this.message,
    this.statusCode,
    this.errorCode,
  });

  factory ApiException.fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const ApiException(
          message: 'API request timed out. Check the connection and retry.',
        );
      case DioExceptionType.connectionError:
        return ApiException(
          message: _networkMessage(error.error),
        );
      case DioExceptionType.badResponse:
        return _fromResponse(error.response);
      case DioExceptionType.badCertificate:
        return const ApiException(
          message: 'Secure connection to the API server failed.',
        );
      case DioExceptionType.cancel:
        return const ApiException(message: 'API request was cancelled.');
      case DioExceptionType.unknown:
        return ApiException(
          message: _networkMessage(error.error ?? error.message),
        );
    }
  }

  static ApiException _fromResponse(Response? response) {
    final statusCode = response?.statusCode;
    final body = response?.data;
    String? message;
    String? errorCode;

    if (body is Map) {
      final nestedError = body['error'];
      final errorObject = nestedError is Map ? nestedError : const {};
      final rawMessage =
          body['message'] ?? errorObject['message'] ?? body['detail'];
      if (rawMessage != null) message = rawMessage.toString();
      final rawCode = body['code'] ?? errorObject['code'];
      if (rawCode != null) errorCode = rawCode.toString();
    }

    return ApiException(
      message: message?.isNotEmpty == true
          ? message!
          : 'API server returned HTTP ${statusCode ?? 'unknown'}.',
      statusCode: statusCode,
      errorCode: errorCode,
    );
  }

  static String _networkMessage(dynamic cause) {
    if (cause is SocketException) {
      return 'Could not reach the API server: ${cause.message}';
    }
    final details = cause?.toString();
    if (details != null && details.isNotEmpty) {
      return 'API connection failed: $details';
    }
    return 'No response from the API server. Check internet access and server availability.';
  }

  @override
  String toString() => message;
}
