enum Gender {
  male,
  female,
  other;

  String toJson() {
    return name;
  }

  static Gender fromJson(String value) {
    return Gender.values.firstWhere((e) => e.name == value);
  }
}

class SubmitBasicInfoRequest {
  final String displayName;
  final Gender gender;
  final int age;
  final String? bio;
  final String? profileImageUrl;

  const SubmitBasicInfoRequest({
    required this.displayName,
    required this.gender,
    required this.age,
    this.bio,
    this.profileImageUrl,
  });

  factory SubmitBasicInfoRequest.fromJson(Map<String, dynamic> json) {
    return SubmitBasicInfoRequest(
      displayName: json['display_name'] as String,
      gender: Gender.fromJson(json['gender'] as String),
      age: json['age'] as int,
      bio: json['bio'] as String?,
      profileImageUrl: json['profile_image_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'display_name': displayName,
      'gender': gender.toJson(),
      'age': age,
      'bio': bio,
      if (profileImageUrl != null) 'profile_image_url': profileImageUrl,
    };
  }

  SubmitBasicInfoRequest copyWith({
    String? displayName,
    Gender? gender,
    int? age,
    String? bio,
    String? profileImageUrl,
  }) {
    return SubmitBasicInfoRequest(
      displayName: displayName ?? this.displayName,
      gender: gender ?? this.gender,
      age: age ?? this.age,
      bio: bio ?? this.bio,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
    );
  }
}
