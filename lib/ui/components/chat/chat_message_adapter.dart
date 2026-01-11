import '../../../data/models/onboarding_message.dart';
import '../../../data/models/responses/avatar_chat_message.dart';
import 'chat_message.dart';

/// オンボーディングメッセージをチャットメッセージビューに変換
///
/// [userProfileImageUrl] を指定すると、ユーザーメッセージのアバターに使用されます。
ChatMessageView toChatMessageView(
  OnboardingMessage message, {
  String? userProfileImageUrl,
}) {
  final isFromCurrentUser = message.senderType == SenderType.user;

  return (
    id: message.id,
    content: message.message,
    createdAt: message.createdAt,
    isFromCurrentUser: isFromCurrentUser,
    senderName: message.senderType == SenderType.avatarAi ? 'AI' : null,
    avatarUrl: isFromCurrentUser ? userProfileImageUrl : null,
  );
}

/// オンボーディングメッセージのリストをチャットメッセージビューのリストに変換
///
/// [userProfileImageUrl] を指定すると、ユーザーメッセージのアバターに使用されます。
List<ChatMessageView> toChatMessageViews(
  List<OnboardingMessage> messages, {
  String? userProfileImageUrl,
}) {
  return messages
      .map(
        (m) => toChatMessageView(m, userProfileImageUrl: userProfileImageUrl),
      )
      .toList();
}

/// アバターチャットメッセージをチャットメッセージビューに変換
///
/// [userProfileImageUrl] を指定すると、ユーザーメッセージのアバターに使用されます。
/// [avatarName] を指定すると、AIメッセージの送信者名に使用されます。
ChatMessageView avatarChatMessageToView(
  AvatarChatMessage message, {
  String? userProfileImageUrl,
  String? avatarName,
  String? avatarProfileImageUrl,
  String? avatarIconUrl,
}) {
  final isFromCurrentUser = message.senderType == SenderType.user;

  return (
    id: message.id,
    content: message.message,
    createdAt: message.createdAt,
    isFromCurrentUser: isFromCurrentUser,
    senderName: message.senderType == SenderType.avatarAi
        ? (avatarName ?? 'AI')
        : null,
    avatarUrl: isFromCurrentUser ? userProfileImageUrl : avatarProfileImageUrl,
  );
}

/// アバターチャットメッセージのリストをチャットメッセージビューのリストに変換
///
/// [userProfileImageUrl] を指定すると、ユーザーメッセージのアバターに使用されます。
/// [avatarName] を指定すると、AIメッセージの送信者名に使用されます。
List<ChatMessageView> avatarChatMessagesToViews(
  List<AvatarChatMessage> messages, {
  String? userProfileImageUrl,
  String? avatarName,
  String? avatarProfileImageUrl,
}) {
  return messages
      .map(
        (m) => avatarChatMessageToView(
          m,
          userProfileImageUrl: userProfileImageUrl,
          avatarName: avatarName,
          avatarProfileImageUrl: avatarProfileImageUrl,
        ),
      )
      .toList();
}
