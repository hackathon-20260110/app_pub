import 'package:cloud_firestore/cloud_firestore.dart';

import '../onboarding_message.dart';

class AvatarChatMessage {
  final String id;
  final String message;
  final SenderType senderType;
  final DateTime createdAt;

  const AvatarChatMessage({
    required this.id,
    required this.message,
    required this.senderType,
    required this.createdAt,
  });

  factory AvatarChatMessage.fromJson(Map<String, dynamic> json) {
    return AvatarChatMessage(
      id: json['id'] as String,
      message: json['message'] as String,
      senderType: SenderType.fromJson(json['sender_type'] as String),
      createdAt: _parseDateTime(json['created_at']),
    );
  }

  static DateTime _parseDateTime(dynamic value) {
    if (value is Timestamp) {
      return value.toDate();
    } else if (value is String) {
      return DateTime.parse(value);
    } else if (value is DateTime) {
      return value;
    } else {
      throw ArgumentError('Unknown datetime format: $value');
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'message': message,
      'sender_type': senderType.toJson(),
      'created_at': createdAt.toIso8601String(),
    };
  }
}
