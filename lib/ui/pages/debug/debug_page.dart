import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../gen/assets.gen.dart';
import '../../components/error_screen.dart';
import '../../components/loading_screen.dart';
import 'debug_page_controller.dart';

class DebugPage extends HookConsumerWidget {
  const DebugPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(debugPageControllerProvider);
    final pages = [
      (path: '/', name: 'home'),
      (path: '/profile', name: 'profile'),
      (path: '/settings', name: 'settings'),
      (path: '/onboarding', name: 'onboarding'),
      (path: '/auth', name: 'auth'),
      (path: '/debug', name: 'debug'),
      (path: '/debug/chat', name: 'chat-debug'),
      (path: '/license', name: 'license'),
      (path: '/chat', name: 'chat'),
      (path: '/chat-list', name: 'chat-list'),
      (path: '/mission', name: 'mission'),
      (path: '/my-profile', name: 'my-profile'),
    ];

    return switch (state) {
      AsyncLoading() => const LoadingScreen(),
      AsyncError(error: final error) => ErrorScreen(
        error: error.toString(),
        onRetry: () => ref.invalidate(debugPageControllerProvider),
      ),
      AsyncData(:final value) => Scaffold(
        appBar: AppBar(title: const Text('Debug Page')),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Assets.images.debug.sampleImage.image(),
              Text('Flavor: ${value.flavor}'),
              Text('Counter: ${value.count}'),
              Row(
                mainAxisAlignment: .center,
                children: [
                  TextButton(
                    onPressed: () => ref
                        .read(debugPageControllerProvider.notifier)
                        .increment(),
                    child: const Text('Increment'),
                  ),
                  TextButton(
                    onPressed: () =>
                        ref.read(debugPageControllerProvider.notifier).reset(),
                    child: const Text('Reset'),
                  ),
                ],
              ),
              const Divider(),
              Text('Health Result: ${value.healthResult}'),
              TextButton(
                onPressed: () => ref
                    .read(debugPageControllerProvider.notifier)
                    .healthCheck(),
                child: const Text('Health Check'),
              ),
              const Divider(),
              Text('Echo Result: ${value.echoResult}'),
              TextButton(
                onPressed: () => ref
                    .read(debugPageControllerProvider.notifier)
                    .echo('Hello, World!'),
                child: const Text('Echo'),
              ),
              const Divider(),
              Text('Auth Result: ${value.authResult}'),
              TextButton(
                onPressed: () =>
                    ref.read(debugPageControllerProvider.notifier).authCheck(),
                child: const Text('Auth Check'),
              ),
              const Divider(),
              Text('ページ遷移'),
              for (final page in pages)
                TextButton(
                  onPressed: () => context.push(page.path),
                  child: Text(page.name),
                ),
            ],
          ),
        ),
      ),
    };
  }
}
