import 'unlocked_user_info.dart';

class GetAvatarChatStatusResponse {
  final bool isMatched;
  final int matchingPoint;
  final List<UnlockedUserInfo>? unlockedUserInfos;

  const GetAvatarChatStatusResponse({
    required this.isMatched,
    required this.matchingPoint,
    this.unlockedUserInfos,
  });

  factory GetAvatarChatStatusResponse.fromJson(Map<String, dynamic> json) {
    return GetAvatarChatStatusResponse(
      isMatched: json['is_matched'] as bool,
      matchingPoint: json['matching_point'] as int,
      unlockedUserInfos: json['unlocked_user_infos'] != null
          ? (json['unlocked_user_infos'] as List<dynamic>)
                .map(
                  (e) => UnlockedUserInfo.fromJson(e as Map<String, dynamic>),
                )
                .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'is_matched': isMatched,
      'matching_point': matchingPoint,
      'unlocked_user_infos': unlockedUserInfos?.map((e) => e.toJson()).toList(),
    };
  }
}
