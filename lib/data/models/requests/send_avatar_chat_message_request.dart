class SendAvatarChatMessageRequest {
  final String content;

  const SendAvatarChatMessageRequest({required this.content});

  Map<String, dynamic> toJson() {
    return {'content': content};
  }
}
