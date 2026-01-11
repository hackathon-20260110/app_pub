import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'chat_message.dart';
import 'chat_message_bubble.dart';

/// チャットメッセージリスト
class ChatMessageList extends HookWidget {
  final List<ChatMessageView> messages;
  final bool showTimestamps;
  final bool showAvatars;
  final Widget? emptyWidget;
  final bool autoScroll;
  final ScrollController? scrollController;

  const ChatMessageList({
    super.key,
    required this.messages,
    this.showTimestamps = false,
    this.showAvatars = true,
    this.emptyWidget,
    this.autoScroll = true,
    this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    final internalScrollController = useMemoized(() => ScrollController());
    final effectiveScrollController =
        scrollController ?? internalScrollController;

    final previousMessageCount = useRef<int>(messages.length);

    useEffect(() {
      void scrollToBottom() {
        if (effectiveScrollController.hasClients) {
          effectiveScrollController.animateTo(
            effectiveScrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      }

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (autoScroll && effectiveScrollController.hasClients) {
          scrollToBottom();
        }
      });

      if (autoScroll &&
          messages.length > previousMessageCount.value &&
          effectiveScrollController.hasClients) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          scrollToBottom();
        });
      }

      previousMessageCount.value = messages.length;
      return null;
    }, [messages.length, autoScroll, effectiveScrollController]);

    useEffect(() {
      return () {
        if (scrollController == null) {
          internalScrollController.dispose();
        }
      };
    }, []);

    if (messages.isEmpty) {
      return emptyWidget ?? _buildDefaultEmptyWidget();
    }

    return ListView.builder(
      controller: effectiveScrollController,
      padding: const EdgeInsets.symmetric(vertical: 16),
      itemCount: messages.length,
      itemBuilder: (context, index) {
        final message = messages[index];

        return ChatMessageBubble(
          message: message,
          showTimestamp: showTimestamps,
          showAvatar: showAvatars,
        );
      },
    );
  }

  Widget _buildDefaultEmptyWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.chat_bubble_outline, size: 64, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            'メッセージがありません',
            style: TextStyle(fontSize: 16, color: Colors.grey[500]),
          ),
          const SizedBox(height: 8),
          Text(
            '最初のメッセージを送信してみましょう',
            style: TextStyle(fontSize: 14, color: Colors.grey[400]),
          ),
        ],
      ),
    );
  }
}
