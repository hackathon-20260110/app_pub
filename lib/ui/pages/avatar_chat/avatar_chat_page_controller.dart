import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../data/models/responses/get_avatar_chat_status_response.dart';
import '../../../data/models/responses/send_avatar_chat_message_response.dart';
import '../../../data/repositories/avatar_chat_repository.dart';

class AvatarChatState {
  final bool isMatched;
  final int matchingPoint;
  final bool isLoading;
  final String? error;

  const AvatarChatState({
    this.isMatched = false,
    this.matchingPoint = 0,
    this.isLoading = false,
    this.error,
  });

  AvatarChatState copyWith({
    bool? isMatched,
    int? matchingPoint,
    bool? isLoading,
    String? error,
  }) {
    return AvatarChatState(
      isMatched: isMatched ?? this.isMatched,
      matchingPoint: matchingPoint ?? this.matchingPoint,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class AvatarChatPageNotifier extends Notifier<AvatarChatState> {
  late String _avatarId;

  void setAvatarId(String avatarId) {
    _avatarId = avatarId;
  }

  @override
  AvatarChatState build() {
    return const AvatarChatState();
  }

  Future<void> loadStatus(String avatarId) async {
    _avatarId = avatarId;
    try {
      final repository = ref.read(avatarChatRepositoryProvider);
      final status = await repository.getStatus(avatarId);
      state = state.copyWith(
        isMatched: status.isMatched,
        matchingPoint: status.matchingPoint,
      );
    } catch (e) {
      debugPrint('Error fetching avatar chat status: $e');
    }
  }

  Future<SendAvatarChatMessageResponse?> sendMessage(String content) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final repository = ref.read(avatarChatRepositoryProvider);
      final response = await repository.sendMessage(_avatarId, content);

      state = state.copyWith(
        isLoading: false,
        isMatched: response.isMatched,
        matchingPoint: response.matchingPoint,
      );

      return response;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return null;
    }
  }

  Future<GetAvatarChatStatusResponse?> refreshStatus() async {
    try {
      final repository = ref.read(avatarChatRepositoryProvider);
      final status = await repository.getStatus(_avatarId);
      state = state.copyWith(
        isMatched: status.isMatched,
        matchingPoint: status.matchingPoint,
      );
      return status;
    } catch (e) {
      debugPrint('Error refreshing status: $e');
      return null;
    }
  }
}

final avatarChatPageControllerProvider =
    NotifierProvider<AvatarChatPageNotifier, AvatarChatState>(
      AvatarChatPageNotifier.new,
    );
