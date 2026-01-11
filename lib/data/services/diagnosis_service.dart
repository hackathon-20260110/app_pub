import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../datasources/dio_provider.dart';
import '../../core/constants.dart';
import '../repositories/user_repository.dart';
import '../../ui/pages/diagnosis/diagnosis_page_controller.dart';

final diagnosisServiceProvider = Provider<DiagnosisService>((ref) {
  return DiagnosisServiceImpl(client: ref.watch(apiClientProvider));
});

abstract interface class DiagnosisService {
  /// 相性診断を実行
  Future<DiagnosisResult> diagnoseChatCompatibility(String avatarId);
}

class DiagnosisServiceImpl implements DiagnosisService {
  final ApiClient client;

  DiagnosisServiceImpl({required this.client});

  @override
  Future<DiagnosisResult> diagnoseChatCompatibility(String avatarId) async {
    if (avatarId.isEmpty) {
      throw UserRepositoryException('Avatar ID cannot be empty');
    }

    try {
      final path = '${Constants.apiEndpoint}/diagnosis/execute';
      final body = {'target_avatar_id': avatarId, 'conversation_data': {}};

      final resp = await client.post(path, data: body);

      if (resp == null) {
        throw UserRepositoryException('Failed to diagnose compatibility');
      }

      if (resp is! Map<String, dynamic>) {
        throw UserRepositoryException('Invalid response format');
      }

      return DiagnosisResult.fromJson(resp);
    } on UserRepositoryException {
      rethrow;
    } catch (e) {
      throw UserRepositoryException('Failed to diagnose compatibility', e);
    }
  }
}
