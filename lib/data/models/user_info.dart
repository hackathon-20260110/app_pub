class UserInfo {
  final String id;
  final String userId;
  final String key;
  final String type;
  final String value;
  final bool isMissionReward;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserInfo({
    required this.id,
    required this.userId,
    required this.key,
    required this.type,
    required this.value,
    required this.isMissionReward,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserInfo.fromJson(Map<String, dynamic> json) {
    return UserInfo(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      key: json['key'] as String,
      type: json['type'] as String,
      value: json['value'] as String,
      isMissionReward: json['is_mission_reward'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }
}
