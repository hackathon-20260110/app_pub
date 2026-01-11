class UpdateUserRequest {
  final String? displayName;
  final int? age;
  final String? bio;
  final String? gender;
  final String? profileImageBase64;

  const UpdateUserRequest({
    this.displayName,
    this.age,
    this.bio,
    this.gender,
    this.profileImageBase64,
  });

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (displayName != null) json['display_name'] = displayName;
    if (age != null) json['age'] = age;
    if (bio != null) json['bio'] = bio;
    if (gender != null) json['gender'] = gender;
    if (profileImageBase64 != null) {
      json['profile_image_base64'] = profileImageBase64;
    }
    return json;
  }
}
