import 'package:app/data/datasources/dio_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/constants.dart';
import '../models/debug_echo_response.dart';

abstract interface class DebugRepository {
  Future<String> healthCheck();
  Future<DebugEchoResponse> echo(String message);
  Future<String> authCheck();
}

class DebugRepositoryImpl implements DebugRepository {
  final ApiClient client;
  DebugRepositoryImpl({required this.client});

  @override
  Future<String> healthCheck() async {
    final path = '${Constants.apiEndpoint}/debug/health';
    final resp = await client.get(path);
    return resp as String;
  }

  @override
  Future<DebugEchoResponse> echo(String message) async {
    final path = '${Constants.apiEndpoint}/debug/echo';
    final resp = await client.post(path, data: {'message': message});

    return DebugEchoResponse.fromJson(resp);
  }

  @override
  Future<String> authCheck() async {
    final path = '${Constants.apiEndpoint}/debug/auth-check';
    final resp = await client.get(path);
    final respMap = resp as Map<String, dynamic>;
    return respMap['user_id'] as String;
  }
}

final debugRepositoryProvider = Provider<DebugRepository>((ref) {
  return DebugRepositoryImpl(client: ref.watch(apiClientProvider));
});
