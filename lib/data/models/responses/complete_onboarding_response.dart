import '../avatar_ai.dart';

class CompleteOnboardingResponse {
  final String message;
  final AvatarAI avatarAi;

  const CompleteOnboardingResponse({
    required this.message,
    required this.avatarAi,
  });

  factory CompleteOnboardingResponse.fromJson(Map<String, dynamic> json) {
    return CompleteOnboardingResponse(
      message: json['message'] as String,
      avatarAi: AvatarAI.fromJson(json['avatar_ai'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {'message': message, 'avatar_ai': avatarAi.toJson()};
  }

  CompleteOnboardingResponse copyWith({String? message, AvatarAI? avatarAi}) {
    return CompleteOnboardingResponse(
      message: message ?? this.message,
      avatarAi: avatarAi ?? this.avatarAi,
    );
  }
}
