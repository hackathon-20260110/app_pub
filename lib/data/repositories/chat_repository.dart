import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/constants.dart';
import '../datasources/dio_provider.dart';
import '../models/responses/get_chats_response.dart';

/// チャット一覧取得用リポジトリインターフェース
abstract interface class ChatRepository {
  /// チャット一覧を取得
  Future<GetChatsResponse> getChats();
}

/// チャット一覧取得用リポジトリ実装
class ChatRepositoryImpl implements ChatRepository {
  final ApiClient client;

  ChatRepositoryImpl({required this.client});

  @override
  Future<GetChatsResponse> getChats() async {
    try {
      final path = '${Constants.apiEndpoint}/chats';
      final resp = await client.get(path);
      return GetChatsResponse.fromJson(resp as Map<String, dynamic>);
    } on DioException catch (e) {
      throw Exception(e);
    }
  }
}

/// チャットリポジトリプロバイダ
final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return ChatRepositoryImpl(client: ref.watch(apiClientProvider));
});
