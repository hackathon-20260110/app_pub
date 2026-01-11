import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/models/responses/chat.dart';
import '../data/repositories/chat_repository.dart';

/// チャット一覧を管理するプロバイダ
class ChatsProvider extends AsyncNotifier<List<Chat>> {
  @override
  Future<List<Chat>> build() async {
    final chatRepository = ref.watch(chatRepositoryProvider);
    final response = await chatRepository.getChats();
    return response.chats;
  }

  /// チャット一覧を再取得
  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final chatRepository = ref.read(chatRepositoryProvider);
      final response = await chatRepository.getChats();
      return response.chats;
    });
  }
}

/// チャット一覧プロバイダ
final chatsProvider = AsyncNotifierProvider<ChatsProvider, List<Chat>>(
  () => ChatsProvider(),
);
