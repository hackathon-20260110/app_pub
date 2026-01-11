import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../gen/assets.gen.dart';
import '../../../providers/app_user.dart';
import '../../components/error_screen.dart';
import '../../components/loading_screen.dart';
import 'onboarding_page_controller.dart';
import 'widgets/basic_info_form.dart';
import 'widgets/onboarding_chat.dart';

class OnboardingPage extends HookConsumerWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(onboardingPageControllerProvider);
    final appUserAsync = ref.watch(appUserProvider);

    // ローディング表示用の状態
    final isFinishing = useState(false);

    // 完了ボタンの有効/無効を判定
    bool isFinishButtonEnabled(String userId) {
      final messagesAsync = ref.watch(onboardingMessagesProvider(userId));
      return messagesAsync.maybeWhen(
        data: (messages) {
          if (messages.isEmpty) return false;
          return messages.last.isOnboardingCompleted;
        },
        orElse: () => false,
      );
    }

    // 完了ボタン押下時の処理
    Future<void> handleFinishOnboarding() async {
      isFinishing.value = true;
      try {
        await ref
            .read(onboardingPageControllerProvider.notifier)
            .finishOnboarding();
        if (context.mounted) {
          context.go('/');
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('エラーが発生しました: $e')));
        }
      } finally {
        isFinishing.value = false;
      }
    }

    // AppBarのactionsを構築
    List<Widget>? buildAppBarActions(OnboardingStep step, String? userId) {
      if (step != OnboardingStep.chatting || userId == null) {
        return null;
      }

      final isEnabled = isFinishButtonEnabled(userId);

      return [
        TextButton(
          onPressed: isEnabled && !isFinishing.value
              ? handleFinishOnboarding
              : null,
          child: Row(
            mainAxisSize: .min,
            children: [const Icon(Icons.check_circle), const Text('完了')],
          ),
        ),
      ];
    }

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: state.whenOrNull(
        data: (data) => AppBar(
          title: Assets.images.brand.mirrLogo.image(width: 48, height: 48),
          centerTitle: true,
          actions: buildAppBarActions(
            data.step,
            appUserAsync.whenOrNull(data: (user) => user.id),
          ),
        ),
      ),
      body: Stack(
        children: [
          // メインコンテンツ
          state.when(
            data: (data) {
              switch (data.step) {
                case OnboardingStep.basicInfo:
                  return const BasicInfoForm();
                case OnboardingStep.chatting:
                  return const OnboardingChat();
                case OnboardingStep.completed:
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.celebration, size: 80, color: Colors.amber),
                        SizedBox(height: 16),
                        Text('オンボーディングが完了しました！'),
                      ],
                    ),
                  );
              }
            },
            loading: () => const LoadingScreen(),
            error: (error, stack) => ErrorScreen(
              error: 'エラーが発生しました',
              onRetry: () => ref.invalidate(onboardingPageControllerProvider),
            ),
          ),

          // アバター作成中のローディングオーバーレイ
          if (isFinishing.value) const _CreatingAvatarOverlay(),
        ],
      ),
    );
  }
}

/// アバター作成中のローディングオーバーレイWidget
class _CreatingAvatarOverlay extends StatelessWidget {
  const _CreatingAvatarOverlay();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      color: Colors.black54,
      child: Center(
        child: Card(
          margin: const EdgeInsets.all(32),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 24),
                Text(
                  'あなたのアバターを作成しています',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'しばらくお待ちください...',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
