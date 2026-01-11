class UserProfile {
  final String userId;
  final String nickname;
  final int age;
  final String? location;
  final String? occupation;
  final int? height; // cm
  final String bio;
  final List<String> photoUrls; // メイン写真 + サブ写真（3〜9枚）

  // ライフスタイル
  final String? smokingStatus; // '吸わない', '時々吸う', '吸う'
  final String? drinkingStatus; // '飲まない', '時々飲む', '飲む'
  final String? holidayStyle; // '平日休み', '土日休み', '不定期'

  // 価値観
  final String? marriageIntention; // 'すぐにでもしたい', 'いい人がいれば', '今は考えていない'
  final String? childrenDesire; // '欲しい', 'どちらでもいい', '欲しくない'

  // 趣味（タグ形式）
  final List<String> hobbies;

  const UserProfile({
    required this.userId,
    required this.nickname,
    required this.age,
    this.location,
    this.occupation,
    this.height,
    required this.bio,
    required this.photoUrls,
    this.smokingStatus,
    this.drinkingStatus,
    this.holidayStyle,
    this.marriageIntention,
    this.childrenDesire,
    required this.hobbies,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      userId: json['user_id'] as String,
      nickname: json['nickname'] as String,
      age: json['age'] as int,
      location: json['location'] as String?,
      occupation: json['occupation'] as String?,
      height: json['height'] as int?,
      bio: json['bio'] as String,
      photoUrls:
          (json['photo_urls'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      smokingStatus: json['smoking_status'] as String?,
      drinkingStatus: json['drinking_status'] as String?,
      holidayStyle: json['holiday_style'] as String?,
      marriageIntention: json['marriage_intention'] as String?,
      childrenDesire: json['children_desire'] as String?,
      hobbies:
          (json['hobbies'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'nickname': nickname,
      'age': age,
      'location': location,
      'occupation': occupation,
      'height': height,
      'bio': bio,
      'photo_urls': photoUrls,
      'smoking_status': smokingStatus,
      'drinking_status': drinkingStatus,
      'holiday_style': holidayStyle,
      'marriage_intention': marriageIntention,
      'children_desire': childrenDesire,
      'hobbies': hobbies,
    };
  }

  UserProfile copyWith({
    String? userId,
    String? nickname,
    int? age,
    String? location,
    String? occupation,
    int? height,
    String? bio,
    List<String>? photoUrls,
    String? smokingStatus,
    String? drinkingStatus,
    String? holidayStyle,
    String? marriageIntention,
    String? childrenDesire,
    List<String>? hobbies,
  }) {
    return UserProfile(
      userId: userId ?? this.userId,
      nickname: nickname ?? this.nickname,
      age: age ?? this.age,
      location: location ?? this.location,
      occupation: occupation ?? this.occupation,
      height: height ?? this.height,
      bio: bio ?? this.bio,
      photoUrls: photoUrls ?? this.photoUrls,
      smokingStatus: smokingStatus ?? this.smokingStatus,
      drinkingStatus: drinkingStatus ?? this.drinkingStatus,
      holidayStyle: holidayStyle ?? this.holidayStyle,
      marriageIntention: marriageIntention ?? this.marriageIntention,
      childrenDesire: childrenDesire ?? this.childrenDesire,
      hobbies: hobbies ?? this.hobbies,
    );
  }
}
