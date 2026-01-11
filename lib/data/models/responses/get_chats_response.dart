import 'chat.dart';

/// GET /chats のレスポンスモデル
class GetChatsResponse {
  final List<Chat> chats;
  final int total;

  const GetChatsResponse({
    required this.chats,
    required this.total,
  });

  factory GetChatsResponse.fromJson(Map<String, dynamic> json) {
    return GetChatsResponse(
      chats: (json['chats'] as List<dynamic>?)
              ?.map((e) => Chat.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'] as int? ?? 0,
    );
  }
}
