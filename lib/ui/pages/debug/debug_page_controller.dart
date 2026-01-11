import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../data/repositories/debug_repository.dart';

final debugPageControllerProvider =
    AsyncNotifierProvider<DebugPageController, DebugPageState>(
      () => DebugPageController(),
    );

class DebugPageController extends AsyncNotifier<DebugPageState> {
  @override
  Future<DebugPageState> build() async {
    await Future.delayed(const Duration(seconds: 1));
    return DebugPageState.initial();
  }

  void increment() {
    state = AsyncValue.data(
      state.value!.copyWith(count: state.value!.count + 1),
    );
  }

  void reset() {
    state = AsyncValue.data(state.value!.copyWith(count: 0));
  }

  void echo(String message) async {
    try {
      final repo = ref.read(debugRepositoryProvider);
      final res = await repo.echo(message);
      state = AsyncValue.data(state.value!.copyWith(echoResult: res.message));
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  void healthCheck() async {
    try {
      final repo = ref.read(debugRepositoryProvider);
      final res = await repo.healthCheck();
      state = AsyncValue.data(state.value!.copyWith(healthResult: res));
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  void authCheck() async {
    try {
      final repo = ref.read(debugRepositoryProvider);
      final res = await repo.authCheck();
      state = AsyncValue.data(state.value!.copyWith(authResult: res));
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}

class DebugPageState {
  final int count;
  final String flavor;
  final String echoResult;
  final String healthResult;
  final String authResult;
  const DebugPageState({
    required this.count,
    required this.flavor,
    required this.echoResult,
    required this.healthResult,
    required this.authResult,
  });

  factory DebugPageState.initial() {
    const flavor = String.fromEnvironment('flavor');
    return DebugPageState(
      count: 0,
      flavor: flavor,
      echoResult: '',
      healthResult: '',
      authResult: '',
    );
  }

  DebugPageState copyWith({
    int? count,
    String? flavor,
    String? echoResult,
    String? healthResult,
    String? authResult,
  }) {
    return DebugPageState(
      count: count ?? this.count,
      flavor: flavor ?? this.flavor,
      echoResult: echoResult ?? this.echoResult,
      healthResult: healthResult ?? this.healthResult,
      authResult: authResult ?? this.authResult,
    );
  }
}
