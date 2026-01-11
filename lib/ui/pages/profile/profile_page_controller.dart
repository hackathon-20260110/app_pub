import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:app/data/repositories/profile_repository.dart';
import 'package:app/data/models/responses/user_profile_response.dart';

/// 指定ユーザーのプロフィール情報を取得するProvider
final profilePageControllerProvider =
    FutureProvider.family<UserProfileResponse, String>((ref, userId) async {
      try {
        final repository = ref.watch(profileRepositoryProvider);
        return await repository.fetchProfile(userId);
      } catch (e) {
        throw Exception(e);
      }
    });
