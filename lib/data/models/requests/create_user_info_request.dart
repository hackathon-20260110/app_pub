class CreateUserInfoRequest {
  final String infoType;
  final String key;
  final String value;
  final bool isMission;
  final String? imageBase64;
  final MissionConfigRequest? missionConfig;

  const CreateUserInfoRequest({
    required this.infoType,
    required this.key,
    required this.value,
    this.isMission = false,
    this.imageBase64,
    this.missionConfig,
  });

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{
      'info_type': infoType,
      'key': key,
      'value': value,
      'is_mission': isMission,
    };
    if (imageBase64 != null) json['image_base64'] = imageBase64;
    if (missionConfig != null) json['mission_config'] = missionConfig!.toJson();
    return json;
  }
}

class MissionConfigRequest {
  final int thresholdPoint;
  final String? unlockCondition;

  const MissionConfigRequest({
    required this.thresholdPoint,
    this.unlockCondition,
  });

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{'threshold_point': thresholdPoint};
    if (unlockCondition != null) json['unlock_condition'] = unlockCondition;
    return json;
  }
}
