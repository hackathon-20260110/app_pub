/*
type UserAvatarChat struct {
	ID         string     `json:"id"`
	SenderType SenderType `json:"sender_type"`
	Message    string     `json:"message"`
	Avatar     Avatar
	CreatedAt  time.Time `json:"created_at"`
}

type UserChat struct {
	ID         string     `json:"id"`
	SenderType SenderType `json:"sender_type"`
	Message    string     `json:"message"`
	User1      User
	User2      User
	CreatedAt  time.Time `json:"created_at"`
}

*/

import 'app_user.dart';
import 'onboarding_message.dart';

class UserChat {
  final String id;
  final SenderType senderType;
  final String message;
  final AppUser user1;
  final AppUser user2;
  final DateTime createdAt;

  const UserChat({
    required this.id,
    required this.senderType,
    required this.message,
    required this.user1,
    required this.user2,
    required this.createdAt,
  });

  factory UserChat.fromJson(Map<String, dynamic> json) {
    return UserChat(
      id: json['id'],
      senderType: SenderType.fromJson(json['sender_type']),
      message: json['message'],
      user1: AppUser.fromJson(json['user1']),
      user2: AppUser.fromJson(json['user2']),
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
