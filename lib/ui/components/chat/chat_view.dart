import 'package:flutter/material.dart';
import 'chat_input_field.dart';
import 'chat_message.dart';
import 'chat_message_list.dart';

/// チャットビュー
class ChatView extends StatelessWidget {
  final List<ChatMessageView> messages;
  final void Function(String message)? onSendMessage;
  final bool showTimestamps;
  final bool showAvatars;
  final bool showTypingIndicator;
  final bool enabled;
  final String? inputHintText;
  final Widget? emptyWidget;
  final Widget? headerWidget;
  final Widget? footerWidget;
  final TextEditingController? inputController;
  final ScrollController? scrollController;

  const ChatView({
    super.key,
    required this.messages,
    this.onSendMessage,
    this.showTimestamps = false,
    this.showAvatars = true,
    this.showTypingIndicator = false,
    this.enabled = true,
    this.inputHintText,
    this.emptyWidget,
    this.headerWidget,
    this.footerWidget,
    this.inputController,
    this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // メッセージリスト部分をタップしたときにキーボードを閉じる
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Column(
        children: [
          // ヘッダー（オプション）
          if (headerWidget != null) headerWidget!,

          // メッセージリスト
          Expanded(
            child: ChatMessageList(
              messages: messages,
              showTimestamps: showTimestamps,
              showAvatars: showAvatars,
              emptyWidget: emptyWidget,
              scrollController: scrollController,
            ),
          ),

          SingleChildScrollView(
            scrollDirection: .horizontal,
            child: Row(
              children: [
                const SizedBox(width: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Text(
                    '僕もよく使います！',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Text(
                    'やっぱりチャージャーがいいですよね！',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Text(
                    '今度一緒に遊びましょう！',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
          // 入力欄
          ChatInputField(
            controller: inputController,
            onSendMessage: onSendMessage,
            hintText: inputHintText,
            enabled: enabled,
            showTypingIndicator: showTypingIndicator,
          ),

          // フッター（オプション）
          if (footerWidget != null) footerWidget!,
        ],
      ),
    );
  }
}
