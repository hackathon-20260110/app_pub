import 'package:cloud_firestore/cloud_firestore.dart';

enum SenderType {
  user,
  system,
  avatarAi;

  String toJson() {
    switch (this) {
      case SenderType.user:
        return 'user';
      case SenderType.system:
        return 'system';
      case SenderType.avatarAi:
        return 'avatar_ai';
    }
  }

  static SenderType fromJson(String value) {
    switch (value) {
      case 'user':
        return SenderType.user;
      case 'system':
        return SenderType.system;
      case 'avatar_ai':
        return SenderType.avatarAi;
      default:
        throw ArgumentError('Unknown SenderType: $value');
    }
  }
}

class OnboardingMessage {
  final String id;
  final String message;
  final SenderType senderType;
  final DateTime createdAt;
  final bool isOnboardingCompleted;

  const OnboardingMessage({
    required this.id,
    required this.message,
    required this.senderType,
    required this.createdAt,
    this.isOnboardingCompleted = false,
  });

  factory OnboardingMessage.fromJson(Map<String, dynamic> json) {
    return OnboardingMessage(
      id: json['id'] as String,
      message: json['message'] as String,
      senderType: SenderType.fromJson(json['sender_type'] as String),
      createdAt: _parseDateTime(json['created_at']),
      isOnboardingCompleted:
          (json['is_onboarding_completed'] ?? json['isOnboardingCompleted'])
              as bool? ??
          false,
    );
  }

  /// Firestore Timestamp / ISO8601 String / DateTime のいずれかを DateTime に変換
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
      'is_onboarding_completed': isOnboardingCompleted,
    };
  }

  OnboardingMessage copyWith({
    String? id,
    String? message,
    SenderType? senderType,
    DateTime? createdAt,
    bool? isOnboardingCompleted,
  }) {
    return OnboardingMessage(
      id: id ?? this.id,
      message: message ?? this.message,
      senderType: senderType ?? this.senderType,
      createdAt: createdAt ?? this.createdAt,
      isOnboardingCompleted:
          isOnboardingCompleted ?? this.isOnboardingCompleted,
    );
  }
}
