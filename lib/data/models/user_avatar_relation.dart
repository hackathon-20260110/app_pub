class UserAvatarRelation {
  final String id;
  final String userId;
  final String avatarId;
  final int matchingPoint;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserAvatarRelation({
    required this.id,
    required this.userId,
    required this.avatarId,
    required this.matchingPoint,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserAvatarRelation.fromJson(Map<String, dynamic> json) {
    try {
      return UserAvatarRelation(
        id: json['id'] as String? ?? '',
        userId: json['user_id'] as String? ?? '',
        avatarId: json['avatar_id'] as String? ?? '',
        matchingPoint: json['matching_point'] as int? ?? 0,
        createdAt: DateTime.parse(json['created_at'] as String),
        updatedAt: DateTime.parse(json['updated_at'] as String),
      );
    } catch (e) {
      throw FormatException('Invalid UserAvatarRelation JSON format: $e');
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'avatar_id': avatarId,
      'matching_point': matchingPoint,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  UserAvatarRelation copyWith({
    String? id,
    String? userId,
    String? avatarId,
    int? matchingPoint,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserAvatarRelation(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      avatarId: avatarId ?? this.avatarId,
      matchingPoint: matchingPoint ?? this.matchingPoint,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserAvatarRelation && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
