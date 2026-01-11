import 'avatar.dart';
import 'onboarding_message.dart';

class UserAvatarChat {
  final String id;
  final SenderType senderType;
  final String message;
  final Avatar avatar;
  final DateTime createdAt;

  const UserAvatarChat({
    required this.id,
    required this.senderType,
    required this.message,
    required this.avatar,
    required this.createdAt,
  });

  factory UserAvatarChat.fromJson(Map<String, dynamic> json) {
    return UserAvatarChat(
      id: json['id'],
      senderType: SenderType.fromJson(json['sender_type']),
      message: json['message'],
      avatar: Avatar.fromJson(json['avatar']),
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
