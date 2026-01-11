enum SenderType {
  user('user', 'ユーザー'),
  avatar('avatar_ai', 'アバターAI'),
  system('system', 'システム');

  const SenderType(this.value, this.displayName);

  final String value;
  final String displayName;

  String toJson() => value;

  static SenderType fromJson(String? value) {
    if (value == null) return SenderType.system;

    return SenderType.values.firstWhere(
      (e) => e.value == value.toLowerCase(),
      orElse: () => SenderType.system,
    );
  }

  String toDisplayString() => displayName;
}
