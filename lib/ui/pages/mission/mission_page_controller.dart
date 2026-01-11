import 'package:hooks_riverpod/hooks_riverpod.dart';

final missionPageControllerProvider =
    AsyncNotifierProvider<MissionPageController, MissionPageState>(() {
      return MissionPageController();
    });

class MissionPageController extends AsyncNotifier<MissionPageState> {
  @override
  Future<MissionPageState> build() async {
    return MissionPageState.initial();
  }
}

class MissionPageState {
  const MissionPageState();

  factory MissionPageState.initial() {
    return const MissionPageState();
  }
}
