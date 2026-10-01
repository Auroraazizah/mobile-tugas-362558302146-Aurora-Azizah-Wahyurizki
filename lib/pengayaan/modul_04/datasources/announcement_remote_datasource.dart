import 'package:dio/dio.dart';

class AnnouncementRemoteDataSource {
  final Dio _dio;

  AnnouncementRemoteDataSource({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: 'https://jsonplaceholder.typicode.com',
                connectTimeout: const Duration(seconds: 10),
                receiveTimeout: const Duration(seconds: 10),
                headers: {
                  'Accept': 'application/json',
                  'User-Agent': 'PoliwangiMobileApp/1.0',
                },
              ),
            ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) => handler.next(options),
        onError: (DioException e, handler) => handler.next(e),
      ),
    );
  }

  Future<List<dynamic>> fetchAnnouncementsRaw() async {
    final response = await _dio.get('/posts?_limit=10');
    return response.data as List<dynamic>;
  }
}