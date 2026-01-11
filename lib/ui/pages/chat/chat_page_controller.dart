import 'package:hooks_riverpod/hooks_riverpod.dart';

final chatPageControllerProvider =
    AsyncNotifierProvider<ChatPageController, ChatPageState>(
      () => ChatPageController(),
    );

class ChatPageController extends AsyncNotifier<ChatPageState> {
  @override
  Future<ChatPageState> build() async {
    return ChatPageState.initial();
  }
}

class ChatPageState {
  const ChatPageState();
  factory ChatPageState.initial() {
    return const ChatPageState();
  }
}
