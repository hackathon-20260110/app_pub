enum Gender {
  male('male', '男性'),
  female('female', '女性'),
  none('none', '未設定');

  const Gender(this.value, this.displayName);

  final String value;
  final String displayName;

  @override
  String toString() => value;

  static Gender fromString(String? value) {
    if (value == null) return Gender.none;

    try {
      return Gender.values.byName(value.toLowerCase());
    } catch (e) {
      return Gender.none;
    }
  }

  // Compatibility alias expected by UserProfile.fromJson
  static Gender fromJson(String? value) => fromString(value);

  String toDisplayString() => displayName;
}
