import '../avatar_with_relation.dart';

class AvatarListResponse {
  final List<AvatarWithRelation> avatars;

  const AvatarListResponse({required this.avatars});

  factory AvatarListResponse.fromJson(Map<String, dynamic> json) {
    return AvatarListResponse(
      avatars: (json['avatars'] as List<dynamic>)
          .map((e) => AvatarWithRelation.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'avatars': avatars.map((e) => e.toJson()).toList()};
  }
}
