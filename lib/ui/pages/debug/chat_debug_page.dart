import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../components/chat/chat.dart';

/// チャット機能のデバッグページ
///
/// 新しいチャットUIコンポーネントをテストするためのデバッグページ
class ChatDebugPage extends HookConsumerWidget {
  const ChatDebugPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final messages = useState<List<ChatMessageView>>([]);
    final showTypingIndicator = useState(false);
    final messageCounter = useRef(0);

    String generateMessageId() {
      return 'msg_${DateTime.now().millisecondsSinceEpoch}_${messageCounter.value++}';
    }

    ChatMessageView createDebugMessage({
      required String content,
      required DateTime createdAt,
      required bool isFromCurrentUser,
    }) {
      return (
        id: generateMessageId(),
        content: content,
        createdAt: createdAt,
        isFromCurrentUser: isFromCurrentUser,
        senderName: isFromCurrentUser ? null : 'デバッグAI',
        avatarUrl: null,
      );
    }

    // 初期メッセージを追加
    useEffect(() {
      final now = DateTime.now();
      messages.value = [
        createDebugMessage(
          content: 'こんにちは！チャット機能のテストへようこそ ',
          createdAt: now.subtract(const Duration(minutes: 5)),
          isFromCurrentUser: false,
        ),
        createDebugMessage(
          content: 'メッセージを送信してみてください！',
          createdAt: now.subtract(const Duration(minutes: 4)),
          isFromCurrentUser: false,
        ),
      ];
      return null;
    }, []);

    void handleSendMessage(String content) async {
      // ユーザーのメッセージを追加
      messages.value = [
        ...messages.value,
        createDebugMessage(
          content: content,
          createdAt: DateTime.now(),
          isFromCurrentUser: true,
        ),
      ];
      showTypingIndicator.value = true;

      // 自動返信をシミュレート
      await Future.delayed(const Duration(seconds: 2));

      showTypingIndicator.value = false;
      messages.value = [
        ...messages.value,
        createDebugMessage(
          content: _generateResponse(content, messages.value.length),
          createdAt: DateTime.now(),
          isFromCurrentUser: false,
        ),
      ];
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('チャット機能デバッグ'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: () {
              messages.value = [];
            },
          ),
        ],
      ),
      body: ChatView(
        messages: messages.value,
        onSendMessage: handleSendMessage,
        showTimestamps: true,
        showAvatars: true,
        showTypingIndicator: showTypingIndicator.value,
        inputHintText: 'デバッグメッセージを入力...',
        emptyWidget: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.bug_report, size: 80, color: Colors.grey),
              const SizedBox(height: 16),
              Text(
                'チャット機能のテスト',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                'メッセージを送信して動作を確認できます',
                style: TextStyle(color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _generateResponse(String userMessage, int messageCount) {
    final responses = [
      'なるほど！「$userMessage」ですね ',
      '確かに「$userMessage」は興味深いですね',
      'そうですね〜 ${userMessage.length}文字のメッセージありがとうございます！',
    ];
    return responses[messageCount % responses.length];
  }
}
