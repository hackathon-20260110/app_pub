import 'package:app/ui/components/error_screen.dart';
import 'package:app/ui/components/loading_screen.dart';
import 'package:app/ui/pages/auth/auth_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AuthPage extends HookConsumerWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(authPageControllerProvider);
    return switch (state) {
      AsyncLoading() => const LoadingScreen(),
      AsyncError(error: final error) => ErrorScreen(
        error: error.toString(),
        onRetry: () => ref.invalidate(authPageControllerProvider),
      ),
      AsyncData() => Scaffold(
        appBar: AppBar(title: const Text('ログイン')),
        body: Column(
          children: [
            TextButton(
              onPressed: () async {
                await ref
                    .read(authPageControllerProvider.notifier)
                    .signInWithGoogle();
              },
              child: const Text('Googleでログイン'),
            ),
          ],
        ),
      ),
    };
  }
}
