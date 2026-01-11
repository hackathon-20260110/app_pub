import 'avatar_chat_message.dart';

class GetAvatarChatMessagesResponse {
  final List<AvatarChatMessage> messages;
  final bool isMatched;
  final int matchingPoint;

  const GetAvatarChatMessagesResponse({
    required this.messages,
    required this.isMatched,
    required this.matchingPoint,
  });

  factory GetAvatarChatMessagesResponse.fromJson(Map<String, dynamic> json) {
    return GetAvatarChatMessagesResponse(
      messages: (json['messages'] as List<dynamic>)
          .map((e) => AvatarChatMessage.fromJson(e as Map<String, dynamic>))
          .toList(),
      isMatched: json['is_matched'] as bool,
      matchingPoint: json['matching_point'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'messages': messages.map((e) => e.toJson()).toList(),
      'is_matched': isMatched,
      'matching_point': matchingPoint,
    };
  }
}
