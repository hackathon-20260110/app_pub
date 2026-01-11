/// チャット情報モデル
/// GET /chats で取得されるチャット一覧の各アイテム
class Chat {
  final String id;
  final String partnerId;
  final String partnerName;
  final String partnerImageUrl;
  final String lastMessage;
  final DateTime? lastMessageAt;
  final int matchingScore;
  final bool isMatched;
  final int unreadCount;
  final String userId;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Chat({
    required this.id,
    required this.partnerId,
    required this.partnerName,
    required this.partnerImageUrl,
    required this.lastMessage,
    this.lastMessageAt,
    required this.matchingScore,
    required this.isMatched,
    required this.unreadCount,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Chat.fromJson(Map<String, dynamic> json) {
    return Chat(
      id: json['id'] as String? ?? '',
      partnerId: json['partner_id'] as String? ?? '',
      partnerName: json['partner_name'] as String? ?? '',
      partnerImageUrl: json['partner_image_url'] as String? ?? '',
      lastMessage: json['last_message'] as String? ?? '',
      lastMessageAt: json['last_message_at'] != null
          ? DateTime.tryParse(json['last_message_at'] as String)
          : null,
      matchingScore: json['matching_score'] as int? ?? 0,
      isMatched: json['is_matched'] as bool? ?? false,
      unreadCount: json['unread_count'] as int? ?? 0,
      userId: json['user_id'] as String? ?? '',
      createdAt: DateTime.tryParse(json['created_at'] as String? ?? '') ??
          DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'partner_id': partnerId,
      'partner_name': partnerName,
      'partner_image_url': partnerImageUrl,
      'last_message': lastMessage,
      'last_message_at': lastMessageAt?.toIso8601String(),
      'matching_score': matchingScore,
      'is_matched': isMatched,
      'unread_count': unreadCount,
      'user_id': userId,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
