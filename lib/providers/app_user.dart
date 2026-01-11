import 'package:app/data/models/app_user.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/repositories/user_repository.dart';

class AppUserProvider extends AsyncNotifier<AppUser> {
  @override
  Future<AppUser> build() async {
    final userRepository = ref.watch(userRepositoryProvider);
    final response = await userRepository.getMe();
    return response.user;
  }
}

final appUserProvider = AsyncNotifierProvider<AppUserProvider, AppUser>(
  () => AppUserProvider(),
);
