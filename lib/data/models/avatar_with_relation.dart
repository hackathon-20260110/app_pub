import 'avatar.dart';
import 'user_avatar_relation.dart';

class AvatarListResponse {
  final List<AvatarWithRelation> avatars;

  const AvatarListResponse({required this.avatars});

  factory AvatarListResponse.fromJson(Map<String, dynamic> json) {
    final avatarsJson = json['avatars'] as List<dynamic>?;
    return AvatarListResponse(
      avatars:
          avatarsJson
              ?.map(
                (e) => AvatarWithRelation.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          [],
    );
  }
}

class AvatarWithRelation {
  final Avatar avatar;
  final UserAvatarRelation? relation;
  final String userDisplayName;
  final int userAge;
  final String userBio;

  const AvatarWithRelation({
    required this.avatar,
    this.relation,
    required this.userDisplayName,
    required this.userAge,
    required this.userBio,
  });

  factory AvatarWithRelation.fromJson(Map<String, dynamic> json) {
    try {
      return AvatarWithRelation(
        avatar: Avatar.fromJson(json['avatar'] as Map<String, dynamic>),
        relation: json['relation'] != null
            ? UserAvatarRelation.fromJson(
                json['relation'] as Map<String, dynamic>,
              )
            : null,
        userDisplayName: json['user_display_name'] as String? ?? '',
        userAge: json['user_age'] as int? ?? 0,
        userBio: json['user_bio'] as String? ?? '',
      );
    } catch (e) {
      throw FormatException('Invalid AvatarWithRelation JSON format: $e');
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'avatar': avatar.toJson(),
      'relation': relation?.toJson(),
      'user_display_name': userDisplayName,
      'user_age': userAge,
      'user_bio': userBio,
    };
  }

  int get currentMatchingPoints => relation?.matchingPoint ?? 0;

  bool get isAiChatAvailable => true;

  bool get isRealChatUnlocked => currentMatchingPoints >= 100;

  UnlockLevel get currentUnlockLevel {
    final points = currentMatchingPoints;
    if (points >= 100) return UnlockLevel.realChat;
    if (points >= 70) return UnlockLevel.additionalPhotos;
    return UnlockLevel.basicProfile;
  }

  // UI用のゲッター
  String get ownerDisplayName => userDisplayName;
  int get ownerAge => userAge;
  String get ownerBio => userBio;

  AvatarWithRelation copyWith({
    Avatar? avatar,
    UserAvatarRelation? relation,
    String? userDisplayName,
    int? userAge,
    String? userBio,
  }) {
    return AvatarWithRelation(
      avatar: avatar ?? this.avatar,
      relation: relation ?? this.relation,
      userDisplayName: userDisplayName ?? this.userDisplayName,
      userAge: userAge ?? this.userAge,
      userBio: userBio ?? this.userBio,
    );
  }
}

enum UnlockLevel {
  basicProfile(0, '基本情報'),
  additionalPhotos(1, '追加写真'),
  realChat(2, '本人チャット');

  const UnlockLevel(this.level, this.displayName);

  final int level;
  final String displayName;
}
