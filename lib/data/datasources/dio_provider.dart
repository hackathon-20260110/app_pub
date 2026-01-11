import 'package:app/providers/current_user.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  final user = ref.watch(currentUserProvider);
  return ApiClient(dio: Dio(), user: user.value);
});

class ApiClient {
  final Dio dio;
  final User? user;
  ApiClient({required this.dio, required this.user});

  Future<void> _setHeaders() async {
    dio.options.headers['Content-Type'] = 'application/json';

    if (user != null) {
      final idToken = await user!.getIdToken();
      dio.options.headers['Authorization'] = 'Bearer $idToken';
    }
  }

  Future<dynamic> get(
    String url, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      await _setHeaders();
      final response = await dio.get(url, queryParameters: queryParameters);
      if (response.statusCode == null) {
        throw Exception('Status code is null: ${response.statusCode}');
      }
      if (!(200 <= response.statusCode! && response.statusCode! < 300)) {
        throw Exception('Status code is not 200${response.statusCode}');
      }

      return response.data;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<dynamic> post(String url, {Map<String, dynamic>? data}) async {
    try {
      await _setHeaders();
      final response = await dio.post(url, data: data);
      if (response.statusCode == null) {
        throw Exception('Status code is null: ${response.statusCode}');
      }
      if (!(200 <= response.statusCode! && response.statusCode! < 300)) {
        throw Exception('Status code is not 200${response.statusCode}');
      }

      return response.data;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<dynamic> put(String url, {Map<String, dynamic>? data}) async {
    try {
      await _setHeaders();
      final response = await dio.put(url, data: data);
      if (response.statusCode == null) {
        throw Exception('Status code is null: ${response.statusCode}');
      }
      if (!(200 <= response.statusCode! && response.statusCode! < 300)) {
        throw Exception('Status code is not 200${response.statusCode}');
      }

      return response.data;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<dynamic> delete(String url, {Map<String, dynamic>? data}) async {
    try {
      await _setHeaders();
      final response = await dio.delete(url, data: data);
      if (response.statusCode == null) {
        throw Exception('Status code is null: ${response.statusCode}');
      }
      if (!(200 <= response.statusCode! && response.statusCode! < 300)) {
        throw Exception('Status code is not 200${response.statusCode}');
      }

      return response.data;
    } catch (e) {
      throw Exception(e);
    }
  }
}
