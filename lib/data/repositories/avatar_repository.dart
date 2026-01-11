import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/constants.dart';
import '../datasources/dio_provider.dart';
import '../models/responses/avatar_list_response.dart';
import '../models/responses/user_avatar_relation.dart';

abstract interface class AvatarRepository {
  Future<AvatarListResponse> getAvatars();
  Future<UserAvatarRelation> updateMatchingPoints(String avatarId, int points);
}

class AvatarRepositoryImpl implements AvatarRepository {
  final ApiClient client;

  AvatarRepositoryImpl({required this.client});

  @override
  Future<AvatarListResponse> getAvatars() async {
    try {
      final path = '${Constants.apiEndpoint}/avatars';
      final resp = await client.get(path);
      return AvatarListResponse.fromJson(resp as Map<String, dynamic>);
    } on DioException catch (e) {
      throw Exception(e);
    }
  }

  @override
  Future<UserAvatarRelation> updateMatchingPoints(
    String avatarId,
    int points,
  ) async {
    try {
      final path = '${Constants.apiEndpoint}/avatars/$avatarId/matching-points';
      final resp = await client.post(path, data: {'points': points});
      return UserAvatarRelation.fromJson(resp as Map<String, dynamic>);
    } on DioException catch (e) {
      throw Exception(e);
    }
  }
}

final avatarRepositoryProvider = Provider<AvatarRepository>((ref) {
  return AvatarRepositoryImpl(client: ref.watch(apiClientProvider));
});
