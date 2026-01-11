import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/constants.dart';
import '../datasources/dio_provider.dart';
import '../exceptions/api_exception.dart';
import '../models/responses/user_profile_response.dart';
import '../models/requests/update_user_request.dart';
import '../models/requests/create_user_info_request.dart';
import '../models/requests/update_user_info_request.dart';

abstract interface class ProfileRepository {
  /// 指定ユーザーのプロフィール情報を取得
  Future<UserProfileResponse> fetchProfile(String userId);

  /// 基本プロフィール情報を更新
  Future<void> updateBasicProfile(UpdateUserRequest request);

  /// ユーザー情報を作成
  Future<void> createUserInfo(CreateUserInfoRequest request);

  /// ユーザー情報を更新
  Future<void> updateUserInfo(String userInfoId, UpdateUserInfoRequest request);
}

class ProfileRepositoryImpl implements ProfileRepository {
  final ApiClient client;

  ProfileRepositoryImpl({required this.client});

  @override
  Future<UserProfileResponse> fetchProfile(String userId) async {
    try {
      final path = '${Constants.apiEndpoint}/users/$userId/profile';
      final resp = await client.get(path);
      return UserProfileResponse.fromJson(resp);
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  @override
  Future<void> updateBasicProfile(UpdateUserRequest request) async {
    try {
      final path = '${Constants.apiEndpoint}/users/me';
      await client.put(path, data: request.toJson());
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  @override
  Future<void> createUserInfo(CreateUserInfoRequest request) async {
    try {
      final path = '${Constants.apiEndpoint}/users/me/info';
      await client.post(path, data: request.toJson());
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  @override
  Future<void> updateUserInfo(
    String userInfoId,
    UpdateUserInfoRequest request,
  ) async {
    try {
      final path = '${Constants.apiEndpoint}/users/me/info/$userInfoId';
      await client.put(path, data: request.toJson());
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  ApiException _handleDioException(DioException e) {
    final statusCode = e.response?.statusCode;
    final data = e.response?.data;
    final message = data is Map<String, dynamic>
        ? data['message'] as String?
        : null;

    switch (statusCode) {
      case 400:
        return BadRequestException(message: message, data: data);
      case 401:
        return UnauthorizedException(message: message, data: data);
      case 403:
        return ForbiddenException(message: message, data: data);
      case 404:
        return NotFoundException(message: message, data: data);
      case 500:
      case 502:
      case 503:
        return InternalServerException(message: message, data: data);
      default:
        if (e.type == DioExceptionType.connectionTimeout ||
            e.type == DioExceptionType.receiveTimeout ||
            e.type == DioExceptionType.sendTimeout) {
          return NetworkException(message: 'タイムアウトしました');
        }
        if (e.type == DioExceptionType.connectionError) {
          return NetworkException(message: 'ネットワークに接続できません');
        }
        return ApiException(
          statusCode: statusCode,
          message: message ?? e.message ?? '不明なエラーが発生しました',
          data: data,
        );
    }
  }
}

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepositoryImpl(client: ref.watch(apiClientProvider));
});
