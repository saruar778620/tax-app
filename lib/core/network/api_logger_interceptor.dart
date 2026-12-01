import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class ApiLoggerInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    debugPrint('[API] -> ${options.method} ${options.uri}');
    if (options.data != null) {
      _logBody('Request body', options.data);
    }
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    debugPrint(
      '[API] <- ${response.requestOptions.method} '
      '${response.requestOptions.uri} | status: ${response.statusCode}',
    );
    _logBody('Response body', response.data);
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final request = err.requestOptions;
    debugPrint(
      '[API] xx ${request.method} ${request.uri} | '
      'status: ${err.response?.statusCode ?? 'no response'}',
    );
    debugPrint('[API] Dio type: ${err.type}');
    debugPrint('[API] Message: ${err.message ?? '(none)'}');
    debugPrint('[API] Cause: ${err.error ?? '(none)'}');
    if (err.response?.data != null) {
      _logBody('Error response body', err.response?.data);
    }
    debugPrint('[API] Stack trace: ${err.stackTrace}');
    handler.next(err);
  }

  void _logBody(String label, dynamic body) {
    final value = body is FormData ? _formDataSummary(body) : _redact(body);
    try {
      debugPrint('[API] $label:\n${const JsonEncoder.withIndent('  ').convert(value)}');
    } catch (_) {
      debugPrint('[API] $label:\n$value');
    }
  }

  Map<String, dynamic> _formDataSummary(FormData formData) {
    return {
      'fields': _redact(Map<String, dynamic>.fromEntries(formData.fields)),
      'files': formData.files
          .map((entry) => {
                'field': entry.key,
                'filename': entry.value.filename,
                'length': entry.value.length,
              })
          .toList(),
    };
  }

  dynamic _redact(dynamic value, [String parentKey = '']) {
    if (value is Map) {
      final identityObject = _containsIdentityFields(value);
      return value.map((key, item) {
        final name = key.toString();
        final privateName = identityObject &&
            const {'name', 'fullname', 'firstname', 'lastname', 'username'}
                .contains(name.toLowerCase().replaceAll('_', ''));
        return MapEntry(
          name,
          _isSensitive(name) || privateName
              ? '<redacted>'
              : _redact(item, name),
        );
      });
    }
    if (value is List) {
      return value.map((item) => _redact(item, parentKey)).toList();
    }
    return value;
  }

  bool _containsIdentityFields(Map value) {
    return value.keys.any((key) {
      final name = key.toString().toLowerCase();
      return name == 'email' || name == 'phone' || name == 'phonenumber';
    });
  }

  bool _isSensitive(String key) {
    final normalized = key.toLowerCase().replaceAll('_', '');
    return normalized.contains('token') ||
        normalized.contains('password') ||
        normalized.contains('secret') ||
        normalized == 'authorization' ||
        normalized.contains('email') ||
        normalized.contains('phone') ||
        normalized.contains('ssn') ||
        normalized.contains('taxid') ||
        normalized.contains('ein') ||
        normalized.contains('birthdate') ||
        normalized == 'dob';
  }
}
