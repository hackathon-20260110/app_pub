import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../data/models/responses/chat.dart';
import '../../../providers/chats_provider.dart';
import '../../components/loading_screen.dart';
import 'widgets/chat_tile.dart';

/// チャット一覧ページ
class ChatListPage extends HookConsumerWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chatsAsync = ref.watch(chatsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('チャット'),
      ),
      body: chatsAsync.when(
        data: (chats) => _ChatListView(chats: chats),
        loading: () => const LoadingScreen(),
        error: (error, stack) => _ErrorView(
          error: error,
          onRetry: () => ref.invalidate(chatsProvider),
        ),
      ),
    );
  }
}

/// チャット一覧表示ウィジェット
class _ChatListView extends StatelessWidget {
  final List<Chat> chats;

  const _ChatListView({required this.chats});

  @override
  Widget build(BuildContext context) {
    if (chats.isEmpty) {
      return const _EmptyView();
    }

    return RefreshIndicator(
      onRefresh: () async {
        final container = ProviderScope.containerOf(context);
        await container.read(chatsProvider.notifier).refresh();
      },
      child: ListView.separated(
        itemCount: chats.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          return ChatTile(chat: chats[index]);
        },
      ),
    );
  }
}

/// チャットがない場合の表示
class _EmptyView extends StatelessWidget {
  const _EmptyView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.chat_bubble_outline, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'チャットがありません',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Text(
            'ホームからアバターとチャットを始めましょう',
            style: TextStyle(fontSize: 14, color: Colors.grey[400]),
          ),
        ],
      ),
    );
  }
}

/// エラー時の表示
class _ErrorView extends StatelessWidget {
  final Object error;
  final VoidCallback onRetry;

  const _ErrorView({required this.error, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.red),
          const SizedBox(height: 16),
          Text('エラーが発生しました', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              error.toString(),
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: onRetry, child: const Text('再試行')),
        ],
      ),
    );
  }
}
