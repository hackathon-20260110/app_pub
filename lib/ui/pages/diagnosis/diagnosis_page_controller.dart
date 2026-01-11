import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../data/models/avatar_with_relation.dart';
import '../../../data/services/diagnosis_service.dart';

final diagnosisPageControllerProvider =
    AsyncNotifierProvider.family<DiagnosisPageController, DiagnosisPageState, AvatarWithRelation>((avatarWithRelation) {
      return DiagnosisPageController(avatarWithRelation: avatarWithRelation);
    });

class DiagnosisPageController extends AsyncNotifier<DiagnosisPageState> {
  final AvatarWithRelation avatarWithRelation;

  DiagnosisPageController({required this.avatarWithRelation});

  @override
  Future<DiagnosisPageState> build() async {
    final s = DiagnosisPageState(
      stage: DiagnosisStage.selection,
      analyzingText: '',
      conversationData: [],
      displayedMessages: [],
      selectedAvatar: avatarWithRelation,
    );
    return s;
  }

  void selectAvatar(AvatarWithRelation avatar) {
    state = AsyncValue.data(state.value!.copyWith(selectedAvatar: avatar));
  }

  Future<void> startDiagnosis() async {
    if (state.value?.selectedAvatar == null) return;

    try {
      // Step 2: 解析中状態に遷移
      state = AsyncValue.data(
        state.value!.copyWith(
          stage: DiagnosisStage.analyzing,
          analyzingText: 'プロフィールを分析中...',
        ),
      );

      // 分析テキストを段階的に変更
      final analyzeTexts = [
        'プロフィールを分析中...',
        '趣味・嗜好を比較中...',
        '会話パターンを生成中...',
        '相性スコアを計算中...',
      ];

      for (int i = 0; i < analyzeTexts.length; i++) {
        if (i > 0) {
          state = AsyncValue.data(
            state.value!.copyWith(analyzingText: analyzeTexts[i]),
          );
        }
        await Future.delayed(const Duration(milliseconds: 1500));
      }

      // API呼び出し
      final service = ref.read(diagnosisServiceProvider);
      final diagnosisData = await service.diagnoseChatCompatibility(
        state.value!.selectedAvatar!.avatar.id,
      );

      // Step 3: 会話シミュレーション開始
      state = AsyncValue.data(
        state.value!.copyWith(
          stage: DiagnosisStage.conversation,
          conversationData: diagnosisData.conversationData,
          diagnosisResult: diagnosisData,
        ),
      );

      await _animateConversation();
    } catch (e) {
      // エラーハンドリング
      state = AsyncValue.data(
        state.value!.copyWith(stage: DiagnosisStage.selection),
      );
      rethrow;
    }
  }

  Future<void> _animateConversation() async {
    final conversationData = state.value!.conversationData;
    final messages = <Map<String, dynamic>>[];

    for (int i = 0; i < conversationData.length; i++) {
      messages.add(conversationData[i]);
      state = AsyncValue.data(
        state.value!.copyWith(displayedMessages: [...messages]),
      );
      await Future.delayed(const Duration(milliseconds: 500));
    }

    // 全会話表示完了後、結果表示に遷移
    await Future.delayed(const Duration(milliseconds: 1000));
    state = AsyncValue.data(
      state.value!.copyWith(stage: DiagnosisStage.result),
    );
  }

  void resetDiagnosis() {
    state = AsyncValue.data(DiagnosisPageState.initial());
  }
}

enum DiagnosisStage { selection, analyzing, conversation, result }

class DiagnosisPageState {
  final DiagnosisStage stage;
  final AvatarWithRelation? selectedAvatar;
  final String analyzingText;
  final List<Map<String, dynamic>> conversationData;
  final List<Map<String, dynamic>> displayedMessages;
  final DiagnosisResult? diagnosisResult;

  const DiagnosisPageState({
    required this.stage,
    this.selectedAvatar,
    required this.analyzingText,
    required this.conversationData,
    required this.displayedMessages,
    this.diagnosisResult,
  });

  factory DiagnosisPageState.initial() {
    return const DiagnosisPageState(
      stage: DiagnosisStage.selection,
      analyzingText: '',
      conversationData: [],
      displayedMessages: [],
    );
  }

  DiagnosisPageState copyWith({
    DiagnosisStage? stage,
    AvatarWithRelation? selectedAvatar,
    String? analyzingText,
    List<Map<String, dynamic>>? conversationData,
    List<Map<String, dynamic>>? displayedMessages,
    DiagnosisResult? diagnosisResult,
  }) {
    return DiagnosisPageState(
      stage: stage ?? this.stage,
      selectedAvatar: selectedAvatar ?? this.selectedAvatar,
      analyzingText: analyzingText ?? this.analyzingText,
      conversationData: conversationData ?? this.conversationData,
      displayedMessages: displayedMessages ?? this.displayedMessages,
      diagnosisResult: diagnosisResult ?? this.diagnosisResult,
    );
  }
}

class DiagnosisResult {
  final int score;
  final int points;
  final String comment;
  final List<Map<String, dynamic>> conversationData;

  const DiagnosisResult({
    required this.score,
    required this.points,
    required this.comment,
    required this.conversationData,
  });

  factory DiagnosisResult.fromJson(Map<String, dynamic> json) {
    return DiagnosisResult(
      score: json['score'] as int? ?? 1,
      points: json['points'] as int? ?? 0,
      comment: json['comment'] as String? ?? '',
      conversationData:
          (json['conversation_data'] as List?)?.cast<Map<String, dynamic>>() ??
          [],
    );
  }
}
