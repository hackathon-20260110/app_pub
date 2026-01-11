import 'avatar.dart';
import 'user_info.dart';

class OnboardingComplete {
  final Avatar avatar;
  final List<UserInfo> userInfos;

  const OnboardingComplete({required this.avatar, required this.userInfos});

  factory OnboardingComplete.fromJson(Map<String, dynamic> json) {
    return OnboardingComplete(
      avatar: Avatar.fromJson(json['avatar'] as Map<String, dynamic>),
      userInfos: (json['user_infos'] as List<dynamic>)
          .map((e) => UserInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
