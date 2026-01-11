import '../app_user.dart';

class AppUserResponse {
  final bool isRegistered;
  final AppUser user;

  const AppUserResponse({required this.isRegistered, required this.user});

  factory AppUserResponse.fromJson(Map<String, dynamic> json) {
    return AppUserResponse(
      isRegistered: json['is_registered'] as bool,
      user: AppUser.fromJson(json['user']),
    );
  }
}
