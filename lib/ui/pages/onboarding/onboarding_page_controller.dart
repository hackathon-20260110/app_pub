import 'dart:io';

import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/utils/image_util.dart';
import '../../../data/models/onboarding_complete.dart';
import '../../../data/models/onboarding_message.dart';
import '../../../data/models/requests/submit_basic_info_request.dart';
import '../../../data/repositories/onboarding_repository.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../providers/app_user.dart';

final onboardingPageControllerProvider =
    AsyncNotifierProvider<OnboardingPageController, OnboardingPageState>(
      OnboardingPageController.new,
    );

class OnboardingPageController extends AsyncNotifier<OnboardingPageState> {
  @override
  Future<OnboardingPageState> build() async {
    // AppUserの変更を監視してステップを導出
    final user = await ref.watch(appUserProvider.future);

    // ステップ判定
    if (user.onboardingCompleted) {
      return const OnboardingPageState(step: OnboardingStep.completed);
    }

    // 基本情報が揃っているかチェック
    final hasBasicInfo =
        user.gender != null &&
        user.age != null &&
        user.bio != null &&
        user.profileImageUrl != null;

    if (hasBasicInfo) {
      return const OnboardingPageState(step: OnboardingStep.chatting);
    }

    return const OnboardingPageState(step: OnboardingStep.basicInfo);
  }

  Future<void> submitBasicInfo({
    required String displayName,
    required Gender gender,
    required int age,
    required String bio,
    required File profileImage,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(userRepositoryProvider);
      final req = CreateUserRequest(
        displayName: displayName,
        gender: gender.name,
        age: age,
        bio: bio,
        profileImageBase64: encodeImageToBase64WithMeta(profileImage),
      );
      await repo.createUser(req);
      // AppUserを再取得して状態を更新
      ref.invalidate(appUserProvider);
      return const OnboardingPageState(step: OnboardingStep.chatting);
    });
  }

  Future<void> startOnboarding() async {
    // チャット中に画面全体をloadingにしない
    final repository = ref.read(onboardingRepositoryProvider);
    await repository.startOnboarding();
  }

  Future<void> sendMessage({required String content}) async {
    final repository = ref.read(onboardingRepositoryProvider);
    await repository.sendOnboardingMessage(content: content);
  }

  /// オンボーディングを完了する
  Future<OnboardingComplete> finishOnboarding() async {
    final repository = ref.read(onboardingRepositoryProvider);
    final result = await repository.finishOnboarding();
    // AppUserを再取得して状態を更新
    ref.invalidate(appUserProvider);
    return result;
  }
}

/// オンボーディングのステップ（3段階）
enum OnboardingStep {
  basicInfo, // 基本情報入力
  chatting, // チャット中
  completed, // 完了
}

class OnboardingPageState {
  final OnboardingStep step;

  const OnboardingPageState({required this.step});

  factory OnboardingPageState.initial() {
    return const OnboardingPageState(step: OnboardingStep.basicInfo);
  }

  OnboardingPageState copyWith({OnboardingStep? step}) {
    return OnboardingPageState(step: step ?? this.step);
  }
}

/// オンボーディングメッセージのストリーム（userIdを必須引数として受け取る）
final onboardingMessagesProvider =
    StreamProvider.family<List<OnboardingMessage>, String>((ref, userId) {
      final repository = ref.watch(onboardingRepositoryProvider);
      return repository.watchOnboardingMessages(userId: userId);
    });
