import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../data/models/avatar_with_relation.dart';
import '../../../data/repositories/avatar_repository.dart';

final homePageControllerProvider =
    AsyncNotifierProvider<HomePageController, HomePageState>(
      () => HomePageController(),
    );

class HomePageController extends AsyncNotifier<HomePageState> {
  @override
  Future<HomePageState> build() async {
    return _loadAvatars();
  }

  Future<HomePageState> _loadAvatars() async {
    try {
      final repo = ref.read(avatarRepositoryProvider);
      final response = await repo.getAvatars();
      return HomePageState(avatars: response.avatars);
    } on Exception catch (e) {
      // 開発環境のみログ出力する場合
      if (const String.fromEnvironment('flavor') == 'dev') {
        // ignore: avoid_print
        print('Error loading avatars: $e');
      }
      rethrow;
    }
  }

  /// 手動でリフレッシュする場合
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _loadAvatars());
  }
}

class HomePageState {
  final List<AvatarWithRelation> avatars;

  const HomePageState({required this.avatars});

  factory HomePageState.initial() {
    return const HomePageState(avatars: []);
  }

  HomePageState copyWith({List<AvatarWithRelation>? avatars}) {
    return HomePageState(avatars: avatars ?? this.avatars);
  }
}
