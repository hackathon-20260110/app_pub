class UnlockedUserInfo {
  final String id;
  final String key;
  final String value;

  const UnlockedUserInfo({
    required this.id,
    required this.key,
    required this.value,
  });

  factory UnlockedUserInfo.fromJson(Map<String, dynamic> json) {
    return UnlockedUserInfo(
      id: json['id'] as String,
      key: json['key'] as String,
      value: json['value'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'key': key, 'value': value};
  }
}
