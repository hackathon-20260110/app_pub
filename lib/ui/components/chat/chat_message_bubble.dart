import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/theme.dart';
import 'chat_message.dart';

/// チャットメッセージバブル
class ChatMessageBubble extends StatelessWidget {
  final ChatMessageView message;
  final bool showTimestamp;
  final bool showAvatar;

  const ChatMessageBubble({
    super.key,
    required this.message,
    this.showTimestamp = false,
    this.showAvatar = false,
  });

  @override
  Widget build(BuildContext context) {
    final isCurrentUser = message.isFromCurrentUser;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        mainAxisAlignment: isCurrentUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isCurrentUser && showAvatar) ...[
            _buildAvatar(),
            const SizedBox(width: 8),
          ],

          Flexible(
            child: Column(
              crossAxisAlignment: isCurrentUser
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                if (!isCurrentUser && message.senderName != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 12, bottom: 4),
                    child: Text(
                      message.senderName!,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),

                Container(
                  decoration: BoxDecoration(
                    gradient: isCurrentUser ? AppColors.primaryGradient : null,
                    color: isCurrentUser ? null : const Color(0xFFF0F0F0),
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(20),
                      topRight: const Radius.circular(20),
                      bottomLeft: Radius.circular(isCurrentUser ? 20 : 4),
                      bottomRight: Radius.circular(isCurrentUser ? 4 : 20),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: isCurrentUser
                            ? AppColors.coralRed.withValues(alpha: 0.3)
                            : Colors.black.withValues(alpha: 0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Text(
                      message.content,
                      style: TextStyle(
                        color: isCurrentUser ? Colors.white : AppColors.black,
                        fontSize: 15,
                        height: 1.4,
                      ),
                    ),
                  ),
                ),

                if (showTimestamp)
                  Padding(
                    padding: const EdgeInsets.only(top: 4, left: 12, right: 12),
                    child: Text(
                      _formatTimestamp(message.createdAt),
                      style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                    ),
                  ),
              ],
            ),
          ),

          if (isCurrentUser && showAvatar) ...[
            const SizedBox(width: 8),
            _buildAvatar(),
          ],
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    final avatarUrl = message.avatarUrl;
    final isCurrentUser = message.isFromCurrentUser;

    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: isCurrentUser ? AppColors.primaryGradient : null,
        color: isCurrentUser ? null : Colors.grey[300],
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: avatarUrl != null
          ? ClipOval(
              child: Image.network(
                avatarUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return _buildDefaultAvatar(isCurrentUser);
                },
              ),
            )
          : _buildDefaultAvatar(isCurrentUser),
    );
  }

  Widget _buildDefaultAvatar(bool isCurrentUser) {
    return Icon(
      isCurrentUser ? Icons.person : Icons.smart_toy,
      size: 20,
      color: isCurrentUser ? Colors.white : Colors.grey[600],
    );
  }

  String _formatTimestamp(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return 'たった今';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}分前';
    } else if (difference.inDays < 1) {
      return DateFormat('HH:mm').format(dateTime);
    } else if (difference.inDays < 7) {
      return '${difference.inDays}日前';
    } else {
      return DateFormat('M/d HH:mm').format(dateTime);
    }
  }
}
