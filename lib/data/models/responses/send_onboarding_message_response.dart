import '../onboarding_message.dart';

class SendOnboardingMessageResponse {
  final String message;
  final OnboardingMessage? sentMessage;

  const SendOnboardingMessageResponse({
    required this.message,
    this.sentMessage,
  });

  factory SendOnboardingMessageResponse.fromJson(Map<String, dynamic> json) {
    return SendOnboardingMessageResponse(
      message: json['message'] as String,
      sentMessage: json['sent_message'] != null
          ? OnboardingMessage.fromJson(
              json['sent_message'] as Map<String, dynamic>,
            )
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      if (sentMessage != null) 'sent_message': sentMessage!.toJson(),
    };
  }
}
