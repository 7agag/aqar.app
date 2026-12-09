import 'package:flutter/foundation.dart';
import 'package:aqar/core/config/app_config.dart';
import 'package:aqar/core/demo_mode/demo_mode_gate.dart';
import 'package:aqar/mock_data/api/mock_dio_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

@singleton
class ApiClient {
  late final Dio _dio;
  final FlutterSecureStorage _storage;

  static const _sensitiveKeys = {
    'authorization',
    'password',
    'current_password',
    'new_password',
    'confirm_password',
    'token',
    'access_token',
    'refresh_token',
    'id_token',
    'secret',
    'otp',
    'pin',
    'cookie',
    'set-cookie',
    'x-api-key',
    'api_key',
  };

  static final _bearerPattern = RegExp(
    r'Bearer\s+[A-Za-z0-9\-._~+/]+=*',
    caseSensitive: false,
  );
  static final _sensitiveFieldPattern = RegExp(
    r'(["\x27]?(?:authorization|password|current_password|new_password|confirm_password|token|access_token|refresh_token|id_token|secret|otp|pin|cookie|set-cookie|x-api-key|api_key)["\x27]?\s*[:=]\s*)(?:"[^"]*"|\x27[^\x27]*\x27|[^\s,}]+)',
    caseSensitive: false,
  );

  ApiClient(this._storage, {DemoModeGate? demoMode}) {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Content-Type': 'application/json',
        },
      ),
    );

    if (demoMode != null) {
      _dio.interceptors.add(MockDioInterceptor(demoMode));
    }

    _dio.interceptors.addAll([
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _storage.read(key: 'access_token');
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (error, handler) {
          if (kDebugMode) {
            debugPrint(
              '[API ERROR] ${error.type} | ${error.requestOptions.uri} | ${_redactLogLine(error.message ?? '')}',
            );
            if (error.response != null) {
              debugPrint(
                '[API ERROR] Status: ${error.response?.statusCode} | Body: ${_redactData(error.response?.data)}',
              );
            }
          }
          handler.next(error);
        },
      ),
      if (kDebugMode)
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          logPrint: (object) => debugPrint(_redactLogLine(object.toString())),
        ),
    ]);
  }

  static dynamic _redactData(dynamic data) {
    if (data is Map) {
      return data.map(
        (key, value) => MapEntry(
          key,
          _sensitiveKeys.contains(key.toString().toLowerCase())
              ? '***REDACTED***'
              : _redactData(value),
        ),
      );
    }
    if (data is List) {
      return data.map(_redactData).toList();
    }
    if (data is String) {
      return _redactLogLine(data);
    }
    return data;
  }

  static String _redactLogLine(String input) {
    return input
        .replaceAll(_bearerPattern, 'Bearer ***REDACTED***')
        .replaceAllMapped(
          _sensitiveFieldPattern,
          (match) => '${match.group(1)}***REDACTED***',
        );
  }

  Dio get dio => _dio;
}