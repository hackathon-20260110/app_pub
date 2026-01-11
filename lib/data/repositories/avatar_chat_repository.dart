import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/constants.dart';
import '../datasources/dio_provider.dart';
import '../models/responses/avatar_chat_message.dart';
import '../models/responses/get_avatar_chat_messages_response.dart';
import '../models/responses/get_avatar_chat_status_response.dart';
import '../models/responses/send_avatar_chat_message_response.dart';

abstract interface class AvatarChatRepository {
  Future<GetAvatarChatMessagesResponse> getMessages(String avatarId);

  Future<SendAvatarChatMessageResponse> sendMessage(
    String avatarId,
    String content,
  );

  Future<GetAvatarChatStatusResponse> getStatus(String avatarId);

  Stream<List<AvatarChatMessage>> watchMessages(String userId, String avatarId);
}

class AvatarChatRepositoryImpl implements AvatarChatRepository {
  final ApiClient client;
  final FirebaseFirestore firestore;

  AvatarChatRepositoryImpl({required this.client, required this.firestore});

  @override
  Future<GetAvatarChatMessagesResponse> getMessages(String avatarId) async {
    try {
      final path = '${Constants.apiEndpoint}/avatar-chats/$avatarId/messages';
      final resp = await client.get(path);
      return GetAvatarChatMessagesResponse.fromJson(
        resp as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw Exception(e);
    }
  }

  @override
  Future<SendAvatarChatMessageResponse> sendMessage(
    String avatarId,
    String content,
  ) async {
    try {
      final path = '${Constants.apiEndpoint}/avatar-chats/$avatarId/messages';
      final resp = await client.post(path, data: {'content': content});
      return SendAvatarChatMessageResponse.fromJson(
        resp as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw Exception(e);
    }
  }

  @override
  Future<GetAvatarChatStatusResponse> getStatus(String avatarId) async {
    try {
      final path = '${Constants.apiEndpoint}/avatar-chats/$avatarId/status';
      final resp = await client.get(path);
      return GetAvatarChatStatusResponse.fromJson(resp as Map<String, dynamic>);
    } on DioException catch (e) {
      throw Exception(e);
    }
  }

  @override
  Stream<List<AvatarChatMessage>> watchMessages(
    String userId,
    String avatarId,
  ) {
    return firestore
        .collection('avatar_chats')
        .doc(userId)
        .collection(avatarId)
        .orderBy('created_at')
        .snapshots()
        .map((event) {
          return event.docs
              .map((doc) => AvatarChatMessage.fromJson(doc.data()))
              .toList();
        });
  }
}

final avatarChatRepositoryProvider = Provider<AvatarChatRepository>((ref) {
  return AvatarChatRepositoryImpl(
    client: ref.watch(apiClientProvider),
    firestore: FirebaseFirestore.instance,
  );
});
