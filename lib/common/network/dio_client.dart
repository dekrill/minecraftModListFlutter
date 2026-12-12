import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Создание единственного HTTP-клиента приложения.
abstract final class DioClient {
  static const String baseUrl = 'https://api.modrinth.com/v2';

  static Dio create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Accept': 'application/json',
          if (!kIsWeb)
            'User-Agent': 'minecraft-mod-list/1.0 (omsk university lab)',
        },
      ),
    );

    if (kDebugMode) {
      dio.interceptors.add(
        LogInterceptor(requestBody: false, responseBody: false),
      );
    }

    return dio;
  }
}
