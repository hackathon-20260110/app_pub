import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/constants.dart';
import '../datasources/dio_provider.dart';
import '../models/onboarding_complete.dart';
import '../models/onboarding_message.dart';
import '../models/responses/send_onboarding_message_response.dart';

abstract interface class OnboardingRepository {
  /// オンボーディングチャットを開始する
  Future<void> startOnboarding();

  /// オンボーディングチャットにメッセージを送信する
  Future<SendOnboardingMessageResponse> sendOnboardingMessage({
    required String content,
  });

  /// オンボーディングを完了する
  Future<OnboardingComplete> finishOnboarding();

  /// オンボーディングチャットのストリーム
  Stream<List<OnboardingMessage>> watchOnboardingMessages({
    required String userId,
  });
}

class OnboardingRepositoryImpl implements OnboardingRepository {
  final ApiClient client;
  final FirebaseFirestore firestore;

  OnboardingRepositoryImpl({required this.client, required this.firestore});

  @override
  Future<void> startOnboarding() async {
    try {
      final path = '${Constants.apiEndpoint}/onboarding/start';
      await client.post(path);
    } on DioException catch (e) {
      throw Exception(e);
    }
  }

  @override
  Future<SendOnboardingMessageResponse> sendOnboardingMessage({
    required String content,
  }) async {
    try {
      final path = '${Constants.apiEndpoint}/onboarding/chats/messages';
      final resp = await client.post(path, data: {'content': content});
      return SendOnboardingMessageResponse.fromJson(resp);
    } on DioException catch (e) {
      throw Exception(e);
    }
  }

  @override
  Future<OnboardingComplete> finishOnboarding() async {
    try {
      final path = '${Constants.apiEndpoint}/onboarding/finish';
      final resp = await client.post(path);
      return OnboardingComplete.fromJson(resp as Map<String, dynamic>);
    } on DioException catch (e) {
      throw Exception(e);
    }
  }

  @override
  Stream<List<OnboardingMessage>> watchOnboardingMessages({
    required String userId,
  }) {
    return firestore
        .collection('onboarding_chats')
        .doc(userId)
        .collection('chats')
        .orderBy('created_at')
        .snapshots()
        .map((event) {
          return event.docs
              .map((doc) => OnboardingMessage.fromJson(doc.data()))
              .toList();
        });
  }
}

final onboardingRepositoryProvider = Provider<OnboardingRepository>((ref) {
  return OnboardingRepositoryImpl(
    client: ref.watch(apiClientProvider),
    firestore: FirebaseFirestore.instance,
  );
});
