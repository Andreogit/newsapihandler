import 'package:dio/dio.dart';
import 'package:newsapi/core/constants/base_url.dart';

class DioClient {
  static final DioClient _instance = DioClient._internal();
  factory DioClient() => _instance;

  late final Dio dio;

  DioClient._internal() {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 10),
        headers: {"Content-Type": "application/json"},
        queryParameters: {'apiKey': 'd5210d2d93244432821cd0a86488c9e7'},
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          print(options.path);
          return handler.next(options);
        },
        onResponse: (response, handler) {
          // print(response.data);
          return handler.next(response);
        },
        onError: (error, handler) {
          print(error.message);
          return handler.next(error);
        },
      ),
    );
  }
}
