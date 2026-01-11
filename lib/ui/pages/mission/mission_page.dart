import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:app/data/models/responses/user_profile_response.dart';
import 'package:app/ui/pages/profile/profile_page_controller.dart';
import 'package:app/ui/components/loading_screen.dart';
import 'package:app/ui/components/error_screen.dart';
import 'package:app/core/theme.dart';

class MissionPage extends HookConsumerWidget {
  const MissionPage({super.key, required this.userId});

  final String userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // プロフィールデータ（ミッション情報含む）を取得
    final profileAsync = ref.watch(profilePageControllerProvider(userId));

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('ミッション一覧'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.coralRed,
        elevation: 0,
      ),
      body: profileAsync.when(
        loading: () => const LoadingScreen(),
        error: (error, stack) => ErrorScreen(error: error.toString()),
        data: (profileData) => _buildMissionList(context, profileData),
      ),
    );
  }

  Widget _buildMissionList(
    BuildContext context,
    UserProfileResponse profileData,
  ) {
    final missions = profileData.missions;

    if (missions.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle_outline, size: 80, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'ミッションはありません',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
          ],
        ),
      );
    }

    // 進行中と完了済みに分ける
    final inProgressMissions = missions.where((m) => !m.isUnlocked).toList();
    final completedMissions = missions.where((m) => m.isUnlocked).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // ユーザー情報ヘッダー
        _buildUserHeader(profileData.basicInfo),
        const SizedBox(height: 24),

        // 進行中のミッション
        if (inProgressMissions.isNotEmpty) ...[
          _buildSectionHeader('進行中のミッション', inProgressMissions.length),
          const SizedBox(height: 12),
          ...inProgressMissions.map((mission) {
            final userInfo = _findUserInfo(
              profileData.userInfoList,
              mission.userInfoId,
            );
            return _buildMissionCard(
              context,
              mission,
              userInfo,
              isCompleted: false,
            );
          }),
          const SizedBox(height: 24),
        ],

        // 完了済みのミッション
        if (completedMissions.isNotEmpty) ...[
          _buildSectionHeader('完了済みのミッション', completedMissions.length),
          const SizedBox(height: 12),
          ...completedMissions.map((mission) {
            final userInfo = _findUserInfo(
              profileData.userInfoList,
              mission.userInfoId,
            );
            return _buildMissionCard(
              context,
              mission,
              userInfo,
              isCompleted: true,
            );
          }),
        ],
      ],
    );
  }

  /// ユーザー情報ヘッダー
  Widget _buildUserHeader(BasicProfileInfo basicInfo) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // プロフィール画像
          CircleAvatar(
            radius: 30,
            backgroundColor: AppColors.coralRed.withValues(alpha: 0.1),
            backgroundImage: basicInfo.profileImageUrl != null
                ? NetworkImage(basicInfo.profileImageUrl!)
                : null,
            child: basicInfo.profileImageUrl == null
                ? Icon(Icons.person, size: 30, color: AppColors.coralRed)
                : null,
          ),
          const SizedBox(width: 16),
          // 名前と年齢
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  basicInfo.displayName,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${basicInfo.age}歳',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.black.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// セクションヘッダー
  Widget _buildSectionHeader(String title, int count) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.black,
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: AppColors.coralRed.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            count.toString(),
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.coralRed,
            ),
          ),
        ),
      ],
    );
  }

  /// ミッションカード
  Widget _buildMissionCard(
    BuildContext context,
    MissionResponse mission,
    UserInfoResponse? userInfo, {
    required bool isCompleted,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: isCompleted
            ? Border.all(color: Colors.green.withValues(alpha: 0.3), width: 2)
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ヘッダー部分（ステータスとアイコン）
          Row(
            children: [
              // ステータスアイコン
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isCompleted
                      ? Colors.green.withValues(alpha: 0.1)
                      : AppColors.coralRed.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  isCompleted ? Icons.check_circle : Icons.lock_outline,
                  color: isCompleted ? Colors.green : AppColors.coralRed,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              // アンロックされる情報
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userInfo?.keyDisplayName ?? '情報',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isCompleted ? '解放済み' : '未解放',
                      style: TextStyle(
                        fontSize: 13,
                        color: isCompleted
                            ? Colors.green
                            : AppColors.black.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // 区切り線
          Divider(color: Colors.grey[300]),

          const SizedBox(height: 12),

          // アンロック条件
          Row(
            children: [
              Icon(
                Icons.flag_outlined,
                size: 18,
                color: AppColors.black.withValues(alpha: 0.6),
              ),
              const SizedBox(width: 8),
              Text(
                '条件',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.black.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            mission.unlockCondition,
            style: const TextStyle(fontSize: 15, color: AppColors.black),
          ),

          const SizedBox(height: 16),

          // 必要ポイント
          Row(
            children: [
              Icon(
                Icons.star_outline,
                size: 18,
                color: AppColors.black.withValues(alpha: 0.6),
              ),
              const SizedBox(width: 8),
              Text(
                '必要ポイント',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.black.withValues(alpha: 0.6),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.sunOrange.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${mission.thresholdPointCondition}pt',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.sunOrange,
                  ),
                ),
              ),
            ],
          ),

          // 完了日時（完了済みの場合のみ）
          if (isCompleted && mission.unlockedAt != null) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(
                  Icons.access_time,
                  size: 18,
                  color: AppColors.black.withValues(alpha: 0.6),
                ),
                const SizedBox(width: 8),
                Text(
                  '完了日時: ${_formatDateTime(mission.unlockedAt!)}',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.black.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  /// user_info_listからuserInfoIdに対応する情報を取得
  UserInfoResponse? _findUserInfo(
    List<UserInfoResponse> userInfoList,
    String userInfoId,
  ) {
    try {
      return userInfoList.firstWhere((info) => info.id == userInfoId);
    } catch (e) {
      return null;
    }
  }

  /// 日時フォーマット
  String _formatDateTime(String dateTimeStr) {
    try {
      final dateTime = DateTime.parse(dateTimeStr);
      return '${dateTime.year}/${dateTime.month}/${dateTime.day} ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
    } catch (e) {
      return dateTimeStr;
    }
  }
}
