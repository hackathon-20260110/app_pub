import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/models/responses/avatar_chat_message.dart';
import '../data/models/avatar_with_relation.dart';
import '../data/repositories/avatar_chat_repository.dart';
import '../data/repositories/avatar_repository.dart';

class AvatarsProvider extends AsyncNotifier<List<AvatarWithRelation>> {
  @override
  Future<List<AvatarWithRelation>> build() async {
    final avatarRepository = ref.watch(avatarRepositoryProvider);
    final response = await avatarRepository.getAvatars();
    return response.avatars;
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final avatarRepository = ref.read(avatarRepositoryProvider);
      final response = await avatarRepository.getAvatars();
      return response.avatars;
    });
  }
}

final avatarsProvider =
    AsyncNotifierProvider<AvatarsProvider, List<AvatarWithRelation>>(
      () => AvatarsProvider(),
    );

final avatarChatMessagesProvider =
    StreamProvider.family<
      List<AvatarChatMessage>,
      ({String userId, String avatarId})
    >((ref, params) {
      final repository = ref.watch(avatarChatRepositoryProvider);
      return repository.watchMessages(params.userId, params.avatarId);
    });
