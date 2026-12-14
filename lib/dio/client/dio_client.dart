import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

/// Configured [Dio] HTTP client with [PrettyDioLogger] attached.
class DioClient {
  /// Creates a [DioClient] targeting [baseUrl].
  DioClient({
    String baseUrl = 'https://fakestoreapi.com',
    bool enableLogging = true,
    HttpClientAdapter? httpClientAdapter,
  }) : dio = Dio(
         BaseOptions(
           baseUrl: baseUrl,
           connectTimeout: const Duration(seconds: 15),
           receiveTimeout: const Duration(seconds: 15),
           headers: const {'Accept': 'application/json'},
         ),
       ) {
    if (httpClientAdapter != null) {
      dio.httpClientAdapter = httpClientAdapter;
    }
    if (enableLogging) {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseHeader: false,
          responseBody: true,
          error: true,
          compact: true,
        ),
      );
    }
  }

  /// Underlying [Dio] instance.
  final Dio dio;
}
