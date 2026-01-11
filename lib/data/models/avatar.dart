class Avatar {
  final String id;
  final String userId;
  final String avatarIconUrl;
  final String prompt;
  final Map<String, dynamic> personalityTraits;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Avatar({
    required this.id,
    required this.userId,
    required this.avatarIconUrl,
    required this.prompt,
    required this.personalityTraits,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Avatar.fromJson(Map<String, dynamic> json) {
    try {
      return Avatar(
        id: json['id'] as String? ?? '',
        userId: json['user_id'] as String? ?? '',
        avatarIconUrl: json['avatar_icon_url'] as String? ?? '',
        prompt: json['prompt'] as String? ?? '',
        personalityTraits: _parseMap(json['personality_traits']),
        createdAt: DateTime.parse(json['created_at'] as String),
        updatedAt: DateTime.parse(json['updated_at'] as String),
      );
    } catch (e) {
      throw FormatException('Invalid Avatar JSON format: $e');
    }
  }

  static Map<String, dynamic> _parseMap(dynamic value) {
    if (value == null) return {};
    if (value is! Map) return {};
    return Map<String, dynamic>.from(value);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'avatar_icon_url': avatarIconUrl,
      'prompt': prompt,
      'personality_traits': personalityTraits,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  Avatar copyWith({
    String? id,
    String? userId,
    String? avatarIconUrl,
    String? prompt,
    Map<String, dynamic>? personalityTraits,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Avatar(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      avatarIconUrl: avatarIconUrl ?? this.avatarIconUrl,
      prompt: prompt ?? this.prompt,
      personalityTraits: personalityTraits ?? Map.from(this.personalityTraits),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Avatar && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
