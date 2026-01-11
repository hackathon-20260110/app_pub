import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/theme.dart';
import '../../../data/models/avatar_with_relation.dart';
import '../../../providers/app_user.dart';
import '../../../providers/avatars_provider.dart';
import '../../components/chat/chat_message_adapter.dart';
import '../../components/chat/chat_view.dart';
import '../../components/loading_screen.dart';
import 'avatar_chat_page_controller.dart';

class AvatarChatPage extends HookConsumerWidget {
  final String avatarId;
  final AvatarWithRelation avatar;

  const AvatarChatPage({
    super.key,
    required this.avatarId,
    required this.avatar,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appUserAsync = ref.watch(appUserProvider);

    return appUserAsync.when(
      data: (user) => _AvatarChatContent(
        avatarId: avatarId,
        userId: user.id,
        userProfileImageUrl: user.profileImageUrl,
        avatar: avatar,
      ),
      loading: () => const Scaffold(body: LoadingScreen()),
      error: (error, stack) => Scaffold(
        appBar: AppBar(title: const Text('チャット')),
        body: Center(child: Text('エラー: $error')),
      ),
    );
  }
}

class _AvatarChatContent extends HookConsumerWidget {
  final String avatarId;
  final String userId;
  final String? userProfileImageUrl;
  final AvatarWithRelation avatar;
  const _AvatarChatContent({
    required this.avatarId,
    required this.userId,
    this.userProfileImageUrl,
    required this.avatar,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final messagesAsync = ref.watch(
      avatarChatMessagesProvider((userId: userId, avatarId: avatarId)),
    );
    final chatState = ref.watch(avatarChatPageControllerProvider);

    // 初回ロード
    final hasLoadedStatus = useRef(false);
    useEffect(() {
      if (!hasLoadedStatus.value) {
        hasLoadedStatus.value = true;
        Future.microtask(() {
          ref
              .read(avatarChatPageControllerProvider.notifier)
              .loadStatus(avatarId);
        });
      }
      return null;
    }, [avatarId]);

    final matchingPoint = chatState.matchingPoint;
    final isMatched = chatState.isMatched;

    return Scaffold(
      appBar: AppBar(
        title: Text(avatar.userDisplayName),
        actions: [
          // マッチングポイント表示
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Row(
              children: [
                const Icon(Icons.favorite, size: 16, color: AppColors.coralRed),
                const SizedBox(width: 4),
                Text(
                  '$matchingPoint pt',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // マッチング済みの場合はバナー表示
          if (isMatched)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.celebration, color: Colors.white, size: 18),
                  SizedBox(width: 8),
                  Text(
                    'マッチング成立！',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          // チャットエリア
          Expanded(
            child: messagesAsync.when(
              data: (messages) {
                final chatMessages = avatarChatMessagesToViews(
                  messages,
                  userProfileImageUrl: userProfileImageUrl,
                  avatarName: avatar.userDisplayName,
                  avatarProfileImageUrl: avatar.avatar.avatarIconUrl,
                );

                return ChatView(
                  messages: chatMessages,
                  onSendMessage: (message) async {
                    await ref
                        .read(avatarChatPageControllerProvider.notifier)
                        .sendMessage(message);
                  },
                  inputHintText: 'メッセージを入力...',
                  showAvatars: true,
                  showTimestamps: false,
                  emptyWidget: const _EmptyChatView(),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 48,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 16),
                    Text('エラー: $error'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => ref.invalidate(
                        avatarChatMessagesProvider((
                          userId: userId,
                          avatarId: avatarId,
                        )),
                      ),
                      child: const Text('再試行'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyChatView extends StatelessWidget {
  const _EmptyChatView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.chat_bubble_outline, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            '会話を始めましょう！',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Text(
            'メッセージを送信してAIとチャットしてください',
            style: TextStyle(fontSize: 14, color: Colors.grey[400]),
          ),
        ],
      ),
    );
  }
}
