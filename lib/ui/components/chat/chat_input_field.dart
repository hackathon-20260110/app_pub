import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../../core/theme.dart';

/// チャット入力フィールド
class ChatInputField extends HookWidget {
  final TextEditingController? controller;
  final void Function(String message)? onSendMessage;
  final String? hintText;
  final bool enabled;
  final bool showTypingIndicator;
  final int maxLines;
  final Widget? prefix;
  final Widget? suffix;

  const ChatInputField({
    super.key,
    this.controller,
    this.onSendMessage,
    this.hintText,
    this.enabled = true,
    this.showTypingIndicator = false,
    this.maxLines = 5,
    this.prefix,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    final textController = useTextEditingController();
    final effectiveController = controller ?? textController;

    final hasText = useState(false);
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 150),
    );
    final scaleAnimation = useMemoized(
      () => Tween<double>(begin: 1.0, end: 0.95).animate(
        CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
      ),
      [animationController],
    );

    useEffect(() {
      void onTextChanged() {
        final hasTextValue = effectiveController.text.trim().isNotEmpty;
        if (hasTextValue != hasText.value) {
          hasText.value = hasTextValue;
        }
      }

      effectiveController.addListener(onTextChanged);
      return () {
        effectiveController.removeListener(onTextChanged);
      };
    }, [effectiveController]);

    void handleSend() {
      final text = effectiveController.text.trim();
      if (text.isEmpty || !enabled) return;

      onSendMessage?.call(text);
      effectiveController.clear();

      // 送信アニメーション
      animationController.forward().then((_) {
        animationController.reverse();
      });
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            offset: const Offset(0, -2),
            blurRadius: 8,
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (showTypingIndicator)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _buildTypingIndicator(context),
                ),

              // 入力エリア
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (prefix != null) ...[prefix!, const SizedBox(width: 8)],

                  Expanded(
                    child: Container(
                      constraints: BoxConstraints(maxHeight: maxLines * 24.0),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F5F5),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: hasText.value
                              ? AppColors.peachOutline
                              : Colors.transparent,
                          width: 1.5,
                        ),
                      ),
                      child: TextField(
                        controller: effectiveController,
                        enabled: enabled,
                        maxLines: null,
                        textInputAction: TextInputAction.newline,
                        decoration: InputDecoration(
                          hintText: hintText ?? 'メッセージを入力...',
                          hintStyle: TextStyle(
                            color: Colors.grey[400],
                            fontSize: 15,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                        ),
                        style: const TextStyle(fontSize: 15, height: 1.4),
                      ),
                    ),
                  ),

                  const SizedBox(width: 8),

                  if (suffix != null) ...[suffix!, const SizedBox(width: 8)],

                  ScaleTransition(
                    scale: scaleAnimation,
                    child: _buildSendButton(hasText.value, enabled, handleSend),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSendButton(
    bool hasTextValue,
    bool enabledValue,
    VoidCallback handleSend,
  ) {
    return GestureDetector(
      onTap: hasTextValue && enabledValue ? handleSend : null,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          gradient: hasTextValue && enabledValue
              ? AppColors.primaryGradient
              : null,
          color: hasTextValue && enabledValue ? null : Colors.grey[300],
          shape: BoxShape.circle,
          boxShadow: hasTextValue && enabledValue
              ? [
                  BoxShadow(
                    color: AppColors.coralRed.withValues(alpha: 0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Icon(
          Icons.send_rounded,
          color: hasTextValue && enabledValue ? Colors.white : Colors.grey[500],
          size: 22,
        ),
      ),
    );
  }

  Widget _buildTypingIndicator(BuildContext context) {
    return Row(
      children: [
        const SizedBox(width: 12),
        _buildDot(0, showTypingIndicator),
        const SizedBox(width: 4),
        _buildDot(1, showTypingIndicator),
        const SizedBox(width: 4),
        _buildDot(2, showTypingIndicator),
        const SizedBox(width: 8),
        Text('入力中...', style: TextStyle(fontSize: 12, color: Colors.grey[500])),
      ],
    );
  }

  Widget _buildDot(int index, bool showTypingIndicatorValue) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 600),
      builder: (context, value, child) {
        final delay = index * 0.2;
        final animValue = (value + delay) % 1.0;
        final opacity = (animValue < 0.5 ? animValue * 2 : (1 - animValue) * 2);

        return Opacity(
          opacity: opacity.clamp(0.3, 1.0),
          child: Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: AppColors.coralRed,
              shape: BoxShape.circle,
            ),
          ),
        );
      },
      onEnd: () {
        if (showTypingIndicatorValue) {}
      },
    );
  }
}
