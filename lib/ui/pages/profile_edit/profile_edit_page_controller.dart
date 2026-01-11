import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:app/data/repositories/profile_repository.dart';
import 'package:app/data/models/requests/update_user_request.dart';
import 'package:app/data/models/requests/create_user_info_request.dart';
import 'package:app/data/models/requests/update_user_info_request.dart';
import 'package:app/ui/pages/profile/profile_page_controller.dart';
import 'package:app/providers/current_user.dart';

final profileEditPageControllerProvider =
    AsyncNotifierProvider<ProfileEditPageController, ProfileEditPageState>(
      () => ProfileEditPageController(),
    );

class ProfileEditPageController extends AsyncNotifier<ProfileEditPageState> {
  @override
  Future<ProfileEditPageState> build() async {
    return ProfileEditPageState.initial();
  }

  /// 基本情報を更新
  Future<void> updateBasicProfile({
    String? displayName,
    int? age,
    String? bio,
    String? gender,
    String? profileImageBase64,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(profileRepositoryProvider);
      final request = UpdateUserRequest(
        displayName: displayName,
        age: age,
        bio: bio,
        gender: gender,
        profileImageBase64: profileImageBase64,
      );
      await repository.updateBasicProfile(request);

      // プロフィール情報を再取得して更新
      final currentUser = ref.read(currentUserProvider).value;
      if (currentUser != null) {
        ref.invalidate(profilePageControllerProvider(currentUser.uid));
      }

      return ProfileEditPageState.success();
    });
  }

  /// ユーザー情報を作成
  Future<void> createUserInfo({
    required String infoType,
    required String key,
    required String value,
    bool isMission = false,
    String? imageBase64,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(profileRepositoryProvider);
      final request = CreateUserInfoRequest(
        infoType: infoType,
        key: key,
        value: value,
        isMission: isMission,
        imageBase64: imageBase64,
      );
      await repository.createUserInfo(request);

      // プロフィール情報を再取得して更新
      final currentUser = ref.read(currentUserProvider).value;
      if (currentUser != null) {
        ref.invalidate(profilePageControllerProvider(currentUser.uid));
      }

      return ProfileEditPageState.success();
    });
  }

  /// ユーザー情報を更新
  Future<void> updateUserInfo({
    required String userInfoId,
    required String value,
    String? imageBase64,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(profileRepositoryProvider);
      final request = UpdateUserInfoRequest(
        value: value,
        imageBase64: imageBase64,
      );
      await repository.updateUserInfo(userInfoId, request);

      // プロフィール情報を再取得して更新
      final currentUser = ref.read(currentUserProvider).value;
      if (currentUser != null) {
        ref.invalidate(profilePageControllerProvider(currentUser.uid));
      }

      return ProfileEditPageState.success();
    });
  }
}

class ProfileEditPageState {
  final bool isSuccess;

  const ProfileEditPageState({this.isSuccess = false});

  factory ProfileEditPageState.initial() {
    return const ProfileEditPageState();
  }

  factory ProfileEditPageState.success() {
    return const ProfileEditPageState(isSuccess: true);
  }
}
