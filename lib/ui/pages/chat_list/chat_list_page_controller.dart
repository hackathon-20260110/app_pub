import 'package:hooks_riverpod/hooks_riverpod.dart';

final chatListPageControllerProvider =
    AsyncNotifierProvider<ChatListPageController, ChatListPageState>(
      () => ChatListPageController(),
    );

class ChatListPageController extends AsyncNotifier<ChatListPageState> {
  @override
  Future<ChatListPageState> build() async {
    return ChatListPageState.initial();
  }
}

class ChatListPageState {
  const ChatListPageState();
  factory ChatListPageState.initial() {
    return const ChatListPageState();
  }
}
