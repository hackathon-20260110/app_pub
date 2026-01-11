class UserAvatarRelation {
  final String id;
  final String avatarId;
  final String userId;
  final int matchingPoint;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserAvatarRelation({
    required this.id,
    required this.avatarId,
    required this.userId,
    required this.matchingPoint,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserAvatarRelation.fromJson(Map<String, dynamic> json) {
    return UserAvatarRelation(
      id: json['id'] as String,
      avatarId: json['avatar_id'] as String,
      userId: json['user_id'] as String,
      matchingPoint: json['matching_point'] as int,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'avatar_id': avatarId,
      'user_id': userId,
      'matching_point': matchingPoint,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
