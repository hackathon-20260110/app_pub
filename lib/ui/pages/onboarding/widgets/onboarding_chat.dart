import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../providers/app_user.dart';
import '../../../components/chat/chat_message_adapter.dart';
import '../../../components/chat/chat_view.dart';
import '../../../components/loading_screen.dart';
import '../onboarding_page_controller.dart';

class OnboardingChat extends HookConsumerWidget {
  const OnboardingChat({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // AppUserからuserIdとprofileImageUrlを取得
    final appUserAsync = ref.watch(appUserProvider);

    return appUserAsync.when(
      data: (user) => _OnboardingChatContent(
        userId: user.id,
        userProfileImageUrl: user.profileImageUrl,
      ),
      loading: () => const LoadingScreen(),
      error: (error, stack) => Center(child: Text('エラー: $error')),
    );
  }
}

class _OnboardingChatContent extends HookConsumerWidget {
  final String userId;
  final String? userProfileImageUrl;

  const _OnboardingChatContent({
    required this.userId,
    this.userProfileImageUrl,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final messagesAsync = ref.watch(onboardingMessagesProvider(userId));

    // startOnboardingを1回だけ呼ぶためのフラグ
    final hasStartedOnboarding = useRef(false);

    // メッセージが空のとき、初回だけstartOnboardingを呼ぶ
    useEffect(() {
      messagesAsync.whenData((messages) {
        if (messages.isEmpty && !hasStartedOnboarding.value) {
          hasStartedOnboarding.value = true;
          // 非同期で呼び出し
          Future.microtask(() {
            ref
                .read(onboardingPageControllerProvider.notifier)
                .startOnboarding();
          });
        }
      });
      return null;
    }, [messagesAsync]);

    return messagesAsync.when(
      data: (messages) {
        // OnboardingMessageをChatMessageViewに変換（userProfileImageUrlを渡す）
        final chatMessages = toChatMessageViews(
          messages,
          userProfileImageUrl: userProfileImageUrl,
        );

        // ChatMessageListの内部auto-scrollとScaffold.resizeToAvoidBottomInsetに任せる
        return ChatView(
          messages: chatMessages,
          onSendMessage: (message) async {
            await ref
                .read(onboardingPageControllerProvider.notifier)
                .sendMessage(content: message);
          },
          inputHintText: 'メッセージを入力...',
          showAvatars: true,
          showTimestamps: false,
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(child: Text('エラー: $error')),
    );
  }
}
