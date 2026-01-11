class AvatarAI {
  final String id;
  final String userId;
  final String name;
  final String? bio;
  final Map<String, dynamic>? personality;
  final DateTime createdAt;
  final DateTime updatedAt;

  const AvatarAI({
    required this.id,
    required this.userId,
    required this.name,
    this.bio,
    this.personality,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AvatarAI.fromJson(Map<String, dynamic> json) {
    return AvatarAI(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      name: json['name'] as String,
      bio: json['bio'] as String?,
      personality: json['personality'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'bio': bio,
      'personality': personality,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  AvatarAI copyWith({
    String? id,
    String? userId,
    String? name,
    String? bio,
    Map<String, dynamic>? personality,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AvatarAI(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      bio: bio ?? this.bio,
      personality: personality ?? this.personality,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
