// プロフィールAPIのレスポンスモデル

class BasicProfileInfo {
  final String id;
  final String displayName;
  final int age;
  final String gender;
  final String bio;
  final String? profileImageUrl;

  const BasicProfileInfo({
    required this.id,
    required this.displayName,
    required this.age,
    required this.gender,
    required this.bio,
    this.profileImageUrl,
  });

  factory BasicProfileInfo.fromJson(Map<String, dynamic> json) {
    return BasicProfileInfo(
      id: json['id'] as String,
      displayName: json['display_name'] as String,
      age: json['age'] as int,
      gender: json['gender'] as String,
      bio: json['bio'] as String,
      profileImageUrl: json['profile_image_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'display_name': displayName,
      'age': age,
      'gender': gender,
      'bio': bio,
      'profile_image_url': profileImageUrl,
    };
  }
}

class UserInfoResponse {
  final String id;
  final String infoType;
  final String key;
  final String value;
  final bool isMission;
  final String keyDisplayName;
  final String? missionId;
  final bool? isUnlocked;

  const UserInfoResponse({
    required this.id,
    required this.infoType,
    required this.key,
    required this.value,
    required this.isMission,
    required this.keyDisplayName,
    this.missionId,
    this.isUnlocked,
  });

  factory UserInfoResponse.fromJson(Map<String, dynamic> json) {
    return UserInfoResponse(
      id: json['id'] as String,
      infoType: json['info_type'] as String,
      key: json['key'] as String,
      value: json['value'] as String,
      isMission: json['is_mission'] as bool,
      keyDisplayName: json['key_display_name'] as String,
      missionId: json['mission_id'] as String?,
      isUnlocked: json['is_unlocked'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'info_type': infoType,
      'key': key,
      'value': value,
      'is_mission': isMission,
      'is_unlocked': isUnlocked,
      'key_display_name': keyDisplayName,
      'mission_id': missionId,
    };
  }
}

class MissionResponse {
  final String id;
  final String userInfoId;
  final String unlockCondition;
  final int thresholdPointCondition;
  final bool isUnlocked;
  final String? unlockedAt;

  const MissionResponse({
    required this.id,
    required this.userInfoId,
    required this.unlockCondition,
    required this.thresholdPointCondition,
    required this.isUnlocked,
    this.unlockedAt,
  });

  factory MissionResponse.fromJson(Map<String, dynamic> json) {
    return MissionResponse(
      id: json['id'] as String,
      userInfoId: json['user_info_id'] as String,
      unlockCondition: json['unlock_condition'] as String,
      thresholdPointCondition: json['threshold_point_condition'] as int,
      isUnlocked: json['is_unlocked'] as bool,
      unlockedAt: json['unlocked_at'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_info_id': userInfoId,
      'unlock_condition': unlockCondition,
      'threshold_point_condition': thresholdPointCondition,
      'is_unlocked': isUnlocked,
      'unlocked_at': unlockedAt,
    };
  }
}

class UserProfileResponse {
  final BasicProfileInfo basicInfo;
  final List<UserInfoResponse> userInfoList;
  final List<MissionResponse> missions;

  const UserProfileResponse({
    required this.basicInfo,
    required this.userInfoList,
    required this.missions,
  });

  factory UserProfileResponse.fromJson(Map<String, dynamic> json) {
    return UserProfileResponse(
      basicInfo: BasicProfileInfo.fromJson(
        json['basic_info'] as Map<String, dynamic>,
      ),
      userInfoList:
          (json['user_info_list'] as List<dynamic>?)
              ?.map((e) => UserInfoResponse.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      missions:
          (json['missions'] as List<dynamic>?)
              ?.map((e) => MissionResponse.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'basic_info': basicInfo.toJson(),
      'user_info_list': userInfoList.map((e) => e.toJson()).toList(),
      'missions': missions.map((e) => e.toJson()).toList(),
    };
  }
}
