import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:app/data/models/responses/user_profile_response.dart';
import 'package:app/ui/pages/profile/widgets/profile_photo_gallery.dart';
import 'package:app/ui/pages/profile/widgets/profile_basic_info.dart';
import 'package:app/ui/pages/profile/widgets/profile_section.dart';
import 'package:app/ui/pages/profile/widgets/profile_tag_chip.dart';
import 'package:app/ui/pages/profile/profile_page_controller.dart';
import 'package:app/ui/components/loading_screen.dart';
import 'package:app/ui/components/error_screen.dart';
import 'package:app/providers/current_user.dart';
import 'package:app/core/theme.dart';

class ProfilePage extends HookConsumerWidget {
  const ProfilePage({super.key, this.userId});
  final String? userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 自分のプロフィールか他人のプロフィールかを判定
    final currentUser = ref.watch(currentUserProvider);
    final targetUserId =
        userId ?? currentUser.value?.uid ?? ''; // 空文字の場合はエラーになる

    // プロフィールデータを監視
    final profileAsync = ref.watch(profilePageControllerProvider(targetUserId));

    return profileAsync.when(
      loading: () => const LoadingScreen(),
      error: (error, stack) => ErrorScreen(error: error.toString()),
      data: (profileData) => _buildProfileContent(context, ref, profileData),
    );
  }

  /// 自分のプロフィールかどうかを判定
  bool _isOwnProfile() {
    return userId == null;
  }

  Widget _buildProfileContent(
    BuildContext context,
    WidgetRef ref,
    UserProfileResponse profileData,
  ) {
    // user_info_listから写真アイテム（URL + ロック状態）を取得
    final photoItems = _extractPhotoItems(profileData.userInfoList);

    // user_info_listから各種情報を取得
    final location = _getInfoValue(profileData.userInfoList, 'location');
    final occupation = _getInfoValue(profileData.userInfoList, 'occupation');
    final heightStr = _getInfoValue(profileData.userInfoList, 'height');
    final height = heightStr != null ? int.tryParse(heightStr) : null;

    // ライフスタイル情報
    final smokingStatus = _getInfoValue(profileData.userInfoList, 'smoking');
    final drinkingStatus = _getInfoValue(profileData.userInfoList, 'drinking');
    final holidayStyle = _getInfoValue(profileData.userInfoList, 'holiday');

    // 価値観情報
    final marriageIntention = _getInfoValue(
      profileData.userInfoList,
      'marriage',
    );
    final childrenDesire = _getInfoValue(profileData.userInfoList, 'children');

    // 趣味（複数の可能性）
    final hobbies = _extractHobbies(profileData.userInfoList);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: CustomScrollView(
        slivers: [
          // 写真ギャラリー付きAppBar
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            backgroundColor: Colors.white,
            foregroundColor: AppColors.coralRed,
            flexibleSpace: FlexibleSpaceBar(
              background: ProfilePhotoGallery(photoItems: photoItems),
            ),
            actions: [
              // 自分のプロフィールの場合のみ編集ボタンを表示
              if (_isOwnProfile())
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => context.push('/profile-edit'),
                ),
            ],
          ),

          // プロフィール詳細
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 基本情報セクション
                  ProfileSection(
                    title: '基本情報',
                    icon: Icons.person,
                    child: ProfileBasicInfo(
                      nickname: profileData.basicInfo.displayName,
                      age: profileData.basicInfo.age,
                      location: location,
                      occupation: occupation,
                      height: height,
                    ),
                  ),

                  // 自己紹介セクション
                  if (profileData.basicInfo.bio.isNotEmpty)
                    ProfileSection(
                      title: '自己紹介',
                      icon: Icons.description,
                      child: Text(
                        profileData.basicInfo.bio,
                        style: const TextStyle(
                          fontSize: 15,
                          height: 1.6,
                          color: AppColors.black,
                        ),
                      ),
                    ),

                  // ライフスタイルセクション
                  if (smokingStatus != null ||
                      drinkingStatus != null ||
                      holidayStyle != null)
                    ProfileSection(
                      title: 'ライフスタイル',
                      icon: Icons.favorite,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (smokingStatus != null)
                            _buildInfoItem(label: 'タバコ', value: smokingStatus),
                          if (drinkingStatus != null)
                            _buildInfoItem(label: 'お酒', value: drinkingStatus),
                          if (holidayStyle != null)
                            _buildInfoItem(label: '休日', value: holidayStyle),
                        ],
                      ),
                    ),

                  // 価値観セクション
                  if (marriageIntention != null || childrenDesire != null)
                    ProfileSection(
                      title: '価値観',
                      icon: Icons.psychology,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (marriageIntention != null)
                            _buildInfoItem(
                              label: '結婚に対する意思',
                              value: marriageIntention,
                            ),
                          if (childrenDesire != null)
                            _buildInfoItem(
                              label: '子供の希望',
                              value: childrenDesire,
                            ),
                        ],
                      ),
                    ),

                  // 趣味セクション
                  if (hobbies.isNotEmpty)
                    ProfileSection(
                      title: '趣味',
                      icon: Icons.sports_esports,
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: hobbies
                            .map((hobby) => ProfileTagChip(label: hobby))
                            .toList(),
                      ),
                    ),

                  // 未解放のミッション項目を表示（ロック状態）
                  _buildLockedMissionsSection(context, ref, profileData),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 未解放のミッション項目セクション
  Widget _buildLockedMissionsSection(
    BuildContext context,
    WidgetRef ref,
    UserProfileResponse profileData,
  ) {
    final lockedInfos = profileData.userInfoList
        .where((info) => info.isMission && info.isUnlocked == false)
        .toList();

    // ミッションが1つでもあれば（ロック済み・解放済み問わず）表示
    if (profileData.missions.isEmpty) {
      return const SizedBox.shrink();
    }

    return ProfileSection(
      title: 'ミッションで解放される情報',
      icon: Icons.lock,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ロックされた情報のリスト
          if (lockedInfos.isNotEmpty)
            ...lockedInfos.map((info) => _buildLockedItem(info.keyDisplayName)),

          // ミッション一覧へのボタン
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                final targetUserId =
                    userId ?? ref.read(currentUserProvider).value?.uid ?? '';
                context.push('/mission/$targetUserId');
              },
              icon: const Icon(Icons.list_alt),
              label: const Text('ミッション一覧を見る'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.coralRed,
                side: const BorderSide(color: AppColors.coralRed),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLockedItem(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          const Icon(Icons.lock_outline, size: 18, color: Colors.grey),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontSize: 15, color: Colors.grey)),
          const Spacer(),
          const Text('未解放', style: TextStyle(fontSize: 13, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildInfoItem({required String label, required String value}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.black.withValues(alpha: 0.6),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: AppColors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// user_info_listから写真アイテム（URL + ロック状態）を抽出
  List<PhotoItem> _extractPhotoItems(List<UserInfoResponse> userInfoList) {
    final photoInfos = userInfoList
        .where((info) => info.infoType == 'photo')
        .toList();

    if (photoInfos.isEmpty) {
      return [];
    }

    return photoInfos.map((info) {
      return PhotoItem(
        url: info.value,
        isLocked: info.isMission && info.isUnlocked == false,
      );
    }).toList();
  }

  /// user_info_listから特定のキーの値を取得
  String? _getInfoValue(List<UserInfoResponse> userInfoList, String key) {
    try {
      final info = userInfoList.firstWhere(
        (info) =>
            info.key == key && (!info.isMission || info.isUnlocked == true),
      );
      return info.value;
    } catch (e) {
      return null;
    }
  }

  /// user_info_listから趣味のリストを抽出
  List<String> _extractHobbies(List<UserInfoResponse> userInfoList) {
    final hobbyInfos = userInfoList
        .where(
          (info) =>
              info.infoType == 'hobby' &&
              (!info.isMission || info.isUnlocked == true),
        )
        .toList();

    return hobbyInfos.map((info) => info.value).toList();
  }
}
