import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:news_app/core/networking/api_endpoints.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioHelper {
  static late Dio dio;

  static void initDio() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        receiveDataWhenStatusError: true,
        connectTimeout: const Duration(seconds: 12),
        receiveTimeout: const Duration(seconds: 12),
        sendTimeout: const Duration(seconds: 12),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );


    // Retry Interceptor (احترافي)
    dio.interceptors.add(
      InterceptorsWrapper(
        onError: (DioException error, ErrorInterceptorHandler handler) async {
          // Retry logic لمشاكل الاتصال
          if (_shouldRetry(error)) {
            log('🔄 Retrying request due to connection error...');
            try {
              if (_shouldRetry(error) && error.requestOptions.extra['retried'] != true) {
                error.requestOptions.extra['retried'] = true;
                return handler.resolve(await dio.fetch(error.requestOptions));
              }
            } catch (e) {
              log('Retry failed: $e');
            }
          }
          return handler.next(error);
        },
      ),
    );

    // Logger (يُفضل إخفاء الـ body في الإنتاج)
    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: false,      // غير إلى false في الإنتاج
        responseBody: false,     // غير إلى false في الإنتاج
        responseHeader: false,
        error: true,
        compact: true,
        logPrint: (object) => log(object.toString()),
      ),
    );
  }

  /// دالة تساعد في تحديد متى نعمل Retry
  static bool _shouldRetry(DioException error) {
    return error.type == DioExceptionType.connectionError ||
        error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        (error.response?.statusCode == null);
  }

  static Future<Response> getRequest({
    required String endPoint,
    required Map<String, dynamic>? query,
  }) async {
    try {
      return await dio.get(endPoint, queryParameters: query);
    } catch (e) {
      log('DioHelper GET Error: $e');
      rethrow;
    }
  }

  static Future<Response> postRequest({
    required String endPoint,
    required Map<String, dynamic>? query,
    dynamic data,
  }) async {
    try {
      return await dio.post(
        endPoint,
        queryParameters: query,
        data: data,
      );
    } catch (e) {
      log('DioHelper POST Error: $e');
      rethrow;
    }
  }
}