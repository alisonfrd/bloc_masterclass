import 'package:dio/dio.dart';

class RawgClient {
  final Dio _dio;

  RawgClient(String apiKey)
    : _dio = Dio(
        BaseOptions(
          baseUrl: 'https://api.rawg.io/api',
          queryParameters: {'key': apiKey},
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );

  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) {
    return _dio.get(path, queryParameters: queryParameters);
  }
}
