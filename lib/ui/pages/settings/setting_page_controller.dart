import 'package:hooks_riverpod/hooks_riverpod.dart';

final settingPageControllerProvider =
    AsyncNotifierProvider<SettingPageController, SettingPageState>(
      () => SettingPageController(),
    );

class SettingPageController extends AsyncNotifier<SettingPageState> {
  @override
  Future<SettingPageState> build() async {
    return SettingPageState.initial();
  }
}

class SettingPageState {
  const SettingPageState();
  factory SettingPageState.initial() {
    return const SettingPageState();
  }
}
