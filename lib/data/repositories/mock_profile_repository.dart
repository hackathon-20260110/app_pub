import 'package:app/data/repositories/profile_repository.dart';
import 'package:app/data/models/responses/user_profile_response.dart';
import 'package:app/data/models/requests/update_user_request.dart';
import 'package:app/data/models/requests/create_user_info_request.dart';
import 'package:app/data/models/requests/update_user_info_request.dart';

/// デバッグ用のモックProfileRepository
/// ログインなしでプロフィール画面をテストできる
class MockProfileRepository implements ProfileRepository {
  // 自分のプロフィールのモックデータ
  static const String _myUserId = 'mock-user-123';

  // 他人のプロフィールのモックデータ
  static const String _otherUserId = 'mock-user-456';

  @override
  Future<UserProfileResponse> fetchProfile(String userId) async {
    // 実際のAPIコールをシミュレート
    await Future.delayed(const Duration(milliseconds: 500));

    if (userId == _myUserId) {
      return _getMyProfile();
    } else if (userId == _otherUserId) {
      return _getOtherUserProfile();
    } else {
      // デフォルトで自分のプロフィールを返す
      return _getMyProfile();
    }
  }

  @override
  Future<void> updateBasicProfile(UpdateUserRequest request) async {
    await Future.delayed(const Duration(milliseconds: 300));
    // モックなので何もしない
  }

  @override
  Future<void> createUserInfo(CreateUserInfoRequest request) async {
    await Future.delayed(const Duration(milliseconds: 300));
    // モックなので何もしない
  }

  @override
  Future<void> updateUserInfo(
    String userInfoId,
    UpdateUserInfoRequest request,
  ) async {
    await Future.delayed(const Duration(milliseconds: 300));
    // モックなので何もしない
  }

  /// 自分のプロフィールのモックデータ
  UserProfileResponse _getMyProfile() {
    return UserProfileResponse(
      basicInfo: const BasicProfileInfo(
        id: _myUserId,
        displayName: '太郎',
        age: 28,
        gender: '男性',
        bio:
            'こんにちは！都内でエンジニアをしています。\n'
            '休日はカフェ巡りや映画鑑賞を楽しんでいます。\n'
            '素敵な出会いを探しています！',
        profileImageUrl: 'https://picsum.photos/400/600?random=1',
      ),
      userInfoList: [
        // 写真
        const UserInfoResponse(
          id: 'info-1',
          infoType: 'photo',
          key: 'photo_1',
          value: 'https://picsum.photos/400/600?random=1',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: 'メイン写真',
        ),
        const UserInfoResponse(
          id: 'info-2',
          infoType: 'photo',
          key: 'photo_2',
          value: 'https://picsum.photos/400/600?random=2',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: 'サブ写真1',
        ),
        const UserInfoResponse(
          id: 'info-3',
          infoType: 'photo',
          key: 'photo_3',
          value: 'https://picsum.photos/400/600?random=3',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: 'サブ写真2',
        ),

        // 基本情報
        const UserInfoResponse(
          id: 'info-4',
          infoType: 'basic',
          key: 'location',
          value: '東京都',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: '居住地',
        ),
        const UserInfoResponse(
          id: 'info-5',
          infoType: 'basic',
          key: 'occupation',
          value: 'エンジニア',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: '職業',
        ),
        const UserInfoResponse(
          id: 'info-6',
          infoType: 'basic',
          key: 'height',
          value: '175',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: '身長',
        ),

        // ライフスタイル
        const UserInfoResponse(
          id: 'info-7',
          infoType: 'lifestyle',
          key: 'smoking',
          value: '吸わない',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: 'タバコ',
        ),
        const UserInfoResponse(
          id: 'info-8',
          infoType: 'lifestyle',
          key: 'drinking',
          value: '時々飲む',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: 'お酒',
        ),
        const UserInfoResponse(
          id: 'info-9',
          infoType: 'lifestyle',
          key: 'holiday',
          value: '土日休み',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: '休日',
        ),

        // 価値観
        const UserInfoResponse(
          id: 'info-10',
          infoType: 'values',
          key: 'marriage',
          value: 'いい人がいれば',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: '結婚に対する意思',
        ),
        const UserInfoResponse(
          id: 'info-11',
          infoType: 'values',
          key: 'children',
          value: '欲しい',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: '子供の希望',
        ),

        // 趣味
        const UserInfoResponse(
          id: 'info-12',
          infoType: 'hobby',
          key: 'hobby_1',
          value: 'カフェ巡り',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: '趣味',
        ),
        const UserInfoResponse(
          id: 'info-13',
          infoType: 'hobby',
          key: 'hobby_2',
          value: '映画鑑賞',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: '趣味',
        ),
        const UserInfoResponse(
          id: 'info-14',
          infoType: 'hobby',
          key: 'hobby_3',
          value: 'ランニング',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: '趣味',
        ),

        // 自分のプロフィールなので、すべての情報が見える
        const UserInfoResponse(
          id: 'info-15',
          infoType: 'basic',
          key: 'income',
          value: '600万円',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: '年収',
        ),
        const UserInfoResponse(
          id: 'info-16',
          infoType: 'values',
          key: 'religion',
          value: '無宗教',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: '宗教',
        ),
      ],
      missions: [
        // 自分のプロフィールには、他人から見た場合のミッション情報が含まれる
        // （実際のAPIの仕様によって変わる可能性あり）
      ],
    );
  }

  /// 他人のプロフィールのモックデータ
  UserProfileResponse _getOtherUserProfile() {
    return UserProfileResponse(
      basicInfo: const BasicProfileInfo(
        id: _otherUserId,
        displayName: '花子',
        age: 26,
        gender: '女性',
        bio:
            'はじめまして！デザイナーをしています。\n'
            '美術館やアートギャラリーに行くのが好きです。\n'
            'よろしくお願いします。',
        profileImageUrl: 'https://picsum.photos/400/600?random=10',
      ),
      userInfoList: [
        // 写真（1枚目は常に公開、2枚目以降はミッションでロック）
        const UserInfoResponse(
          id: 'info-21',
          infoType: 'photo',
          key: 'photo_1',
          value: 'https://picsum.photos/400/600?random=10',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: 'メイン写真',
        ),
        const UserInfoResponse(
          id: 'info-22',
          infoType: 'photo',
          key: 'photo_2',
          value: 'https://picsum.photos/400/600?random=11',
          isMission: true,
          isUnlocked: true, // 完了済みのミッションで解放
          keyDisplayName: 'サブ写真1',
          missionId: 'mission-photo-1',
        ),
        const UserInfoResponse(
          id: 'info-22-2',
          infoType: 'photo',
          key: 'photo_3',
          value: 'https://picsum.photos/400/600?random=12',
          isMission: true,
          isUnlocked: false,
          keyDisplayName: 'サブ写真2',
          missionId: 'mission-photo-2',
        ),
        const UserInfoResponse(
          id: 'info-22-3',
          infoType: 'photo',
          key: 'photo_4',
          value: 'https://picsum.photos/400/600?random=13',
          isMission: true,
          isUnlocked: false,
          keyDisplayName: 'サブ写真3',
          missionId: 'mission-photo-3',
        ),

        // 基本情報
        const UserInfoResponse(
          id: 'info-23',
          infoType: 'basic',
          key: 'location',
          value: '神奈川県',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: '居住地',
        ),
        const UserInfoResponse(
          id: 'info-24',
          infoType: 'basic',
          key: 'occupation',
          value: 'デザイナー',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: '職業',
        ),
        const UserInfoResponse(
          id: 'info-25',
          infoType: 'basic',
          key: 'height',
          value: '162',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: '身長',
        ),

        // ライフスタイル
        const UserInfoResponse(
          id: 'info-26',
          infoType: 'lifestyle',
          key: 'smoking',
          value: '吸わない',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: 'タバコ',
        ),
        const UserInfoResponse(
          id: 'info-27',
          infoType: 'lifestyle',
          key: 'drinking',
          value: '飲まない',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: 'お酒',
        ),

        // 趣味
        const UserInfoResponse(
          id: 'info-28',
          infoType: 'hobby',
          key: 'hobby_1',
          value: '美術館巡り',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: '趣味',
        ),
        const UserInfoResponse(
          id: 'info-29',
          infoType: 'hobby',
          key: 'hobby_2',
          value: 'ヨガ',
          isMission: false,
          isUnlocked: true,
          keyDisplayName: '趣味',
        ),

        // ミッションでロックされている情報（より多くロック）
        const UserInfoResponse(
          id: 'info-30',
          infoType: 'lifestyle',
          key: 'holiday',
          value: '平日休み',
          isMission: true,
          isUnlocked: false,
          keyDisplayName: '休日',
          missionId: 'mission-3',
        ),
        const UserInfoResponse(
          id: 'info-31',
          infoType: 'values',
          key: 'marriage',
          value: 'すぐにでもしたい',
          isMission: true,
          isUnlocked: false,
          keyDisplayName: '結婚に対する意思',
          missionId: 'mission-4',
        ),
        const UserInfoResponse(
          id: 'info-32',
          infoType: 'values',
          key: 'children',
          value: 'どちらでもいい',
          isMission: true,
          isUnlocked: false,
          keyDisplayName: '子供の希望',
          missionId: 'mission-5',
        ),
      ],
      missions: [
        // 完了済みのミッション（1つは解放済み）
        const MissionResponse(
          id: 'mission-photo-1',
          userInfoId: 'info-22',
          unlockCondition: 'メッセージを3回やり取りする',
          thresholdPointCondition: 3,
          isUnlocked: true,
          unlockedAt: '2024-01-15T10:30:00Z',
        ),

        // 進行中のミッション
        const MissionResponse(
          id: 'mission-photo-2',
          userInfoId: 'info-22-2',
          unlockCondition: 'メッセージを5回やり取りする',
          thresholdPointCondition: 5,
          isUnlocked: false,
        ),
        const MissionResponse(
          id: 'mission-photo-3',
          userInfoId: 'info-22-3',
          unlockCondition: 'メッセージを10回やり取りする',
          thresholdPointCondition: 10,
          isUnlocked: false,
        ),
        const MissionResponse(
          id: 'mission-3',
          userInfoId: 'info-30',
          unlockCondition: 'お互いに「いいね」を送り合う',
          thresholdPointCondition: 5,
          isUnlocked: false,
        ),
        const MissionResponse(
          id: 'mission-4',
          userInfoId: 'info-31',
          unlockCondition: '相手のプロフィールを3回以上閲覧する',
          thresholdPointCondition: 15,
          isUnlocked: false,
        ),
        const MissionResponse(
          id: 'mission-5',
          userInfoId: 'info-32',
          unlockCondition: '共通の趣味について会話する',
          thresholdPointCondition: 15,
          isUnlocked: false,
        ),
      ],
    );
  }

  static String get myUserId => _myUserId;
  static String get otherUserId => _otherUserId;
}
