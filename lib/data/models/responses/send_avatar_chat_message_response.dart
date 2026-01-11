import 'avatar_chat_message.dart';
import 'unlocked_user_info.dart';

class SendAvatarChatMessageResponse {
  final AvatarChatMessage? avatarResponse;
  final bool isMatched;
  final int matchingPoint;
  final int pointChange;
  final List<UnlockedUserInfo>? unlockedMissions;
  final String? message;

  const SendAvatarChatMessageResponse({
    this.avatarResponse,
    required this.isMatched,
    required this.matchingPoint,
    required this.pointChange,
    this.unlockedMissions,
    this.message,
  });

  factory SendAvatarChatMessageResponse.fromJson(Map<String, dynamic> json) {
    return SendAvatarChatMessageResponse(
      avatarResponse: json['avatar_response'] != null
          ? AvatarChatMessage.fromJson(
              json['avatar_response'] as Map<String, dynamic>,
            )
          : null,
      isMatched: json['is_matched'] as bool,
      matchingPoint: json['matching_point'] as int,
      pointChange: json['point_change'] as int,
      unlockedMissions: json['unlocked_missions'] != null
          ? (json['unlocked_missions'] as List<dynamic>)
                .map(
                  (e) => UnlockedUserInfo.fromJson(e as Map<String, dynamic>),
                )
                .toList()
          : null,
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'avatar_response': avatarResponse?.toJson(),
      'is_matched': isMatched,
      'matching_point': matchingPoint,
      'point_change': pointChange,
      'unlocked_missions': unlockedMissions?.map((e) => e.toJson()).toList(),
      'message': message,
    };
  }
}
