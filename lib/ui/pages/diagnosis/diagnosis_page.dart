import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../data/models/avatar_with_relation.dart';
import 'diagnosis_page_controller.dart';

class DiagnosisPage extends HookConsumerWidget {
  const DiagnosisPage({required this.avatarWithRelation, super.key});

  final AvatarWithRelation avatarWithRelation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(
      diagnosisPageControllerProvider(avatarWithRelation),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('相性診断'),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SafeArea(
        child: switch (state) {
          AsyncLoading() => const Center(child: CircularProgressIndicator()),
          AsyncError() => const Center(child: Text('エラーが発生しました')),
          AsyncData(:final value) => switch (value.stage) {
            DiagnosisStage.selection => _buildSelectionView(
              context,
              ref,
              value,
            ),
            DiagnosisStage.analyzing => _buildAnalyzingView(context, value),
            DiagnosisStage.conversation => _buildConversationView(
              context,
              value,
            ),
            DiagnosisStage.result => _buildResultView(context, ref, value),
          },
        },
      ),
    );
  }

  Widget _buildSelectionView(
    BuildContext context,
    WidgetRef ref,
    DiagnosisPageState state,
  ) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            '相性診断をしてみましょう',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const Text(
            'AI分析によって、あなたとの相性を診断します',
            style: TextStyle(fontSize: 16, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const Spacer(),
          if (state.selectedAvatar != null) ...[
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.purple.shade200),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundImage: NetworkImage(
                      state.selectedAvatar!.avatar.avatarIconUrl,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          state.selectedAvatar!.ownerDisplayName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${state.selectedAvatar!.ownerAge}歳',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
          ],
          ElevatedButton(
            onPressed: state.selectedAvatar != null
                ? () => ref
                      .read(
                        diagnosisPageControllerProvider(
                          avatarWithRelation,
                        ).notifier,
                      )
                      .startDiagnosis()
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              '診断開始',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildAnalyzingView(BuildContext context, DiagnosisPageState state) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.purple.shade300,
                        width: 3,
                      ),
                    ),
                  )
                  .animate(onPlay: (controller) => controller.repeat())
                  .scale(
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1.2, 1.2), // to: に修正
                    duration: 2000.ms,
                    curve: Curves.easeInOut,
                  )
                  .fadeIn(duration: 500.ms)
                  .fadeOut(begin: 1.0, duration: 2000.ms), // to: に修正

              Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.purple.shade400,
                        width: 3,
                      ),
                    ),
                  )
                  .animate(onPlay: (controller) => controller.repeat())
                  .scale(
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1.2, 1.2), // to: に修正
                    duration: 2000.ms,
                    curve: Curves.easeInOut,
                  )
                  .fadeIn(duration: 500.ms, delay: 200.ms)
                  .fadeOut(begin: 1.0, duration: 2000.ms), // to: に修正

              Container(
                    width: 80,
                    height: 80,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [Colors.purple, Colors.pink],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: const Icon(
                      Icons.favorite,
                      color: Colors.white,
                      size: 32,
                    ),
                  )
                  .animate(onPlay: (controller) => controller.repeat())
                  .rotate(duration: 3000.ms)
                  .shimmer(duration: 2000.ms, color: Colors.purple.shade100),

              ...List.generate(4, (index) {
                return Transform.translate(
                  offset: Offset(
                    45 * (index % 2 == 0 ? 1 : -1),
                    45 * (index < 2 ? -1 : 1),
                  ),
                  child:
                      Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: index % 2 == 0
                                  ? Colors.purple.shade400
                                  : Colors.pink.shade400,
                            ),
                          )
                          .animate(onPlay: (controller) => controller.repeat())
                          .scale(
                            begin: const Offset(0.5, 0.5),
                            end: const Offset(1.5, 1.5), // to: に修正
                            duration: 1500.ms,
                            curve: Curves.easeInOut,
                          )
                          .fadeIn(duration: 750.ms, delay: (index * 200).ms)
                          .fadeOut(begin: 1.0, duration: 1500.ms), // to: に修正
                );
              }),
            ],
          ),
          const SizedBox(height: 48),
          AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                child: Text(
                  state.analyzingText,
                  key: ValueKey(state.analyzingText),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.purple,
                  ),
                ),
              )
              .animate()
              .fadeIn(duration: 400.ms)
              .slideY(begin: 0.3, end: 0.0), // to: に修正

          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (index) {
              return Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.purple.shade400,
                    ),
                  )
                  .animate(onPlay: (controller) => controller.repeat())
                  .scale(
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1.4, 1.4), // to: に修正
                    duration: 600.ms,
                    curve: Curves.easeInOut,
                  )
                  .fadeIn(duration: 300.ms, delay: (index * 150).ms)
                  .fadeOut(begin: 1.0, duration: 600.ms); // to: に修正
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildConversationView(
    BuildContext context,
    DiagnosisPageState state,
  ) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text(
            '会話シミュレーション',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: state.displayedMessages.length,
              itemBuilder: (context, index) {
                final message = state.displayedMessages[index];
                final isUser = message['sender'] == 'user';

                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisAlignment: isUser
                        ? MainAxisAlignment.end
                        : MainAxisAlignment.start,
                    children: [
                      if (!isUser) ...[
                        CircleAvatar(
                              radius: 16,
                              backgroundImage: NetworkImage(
                                state.selectedAvatar!.avatar.avatarIconUrl,
                              ),
                            )
                            .animate()
                            .shimmer(
                              duration: 800.ms,
                              color: Colors.purple[100],
                            )
                            .scale(
                              begin: const Offset(0.8, 0.8),
                              end: const Offset(1.0, 1.0), // to: に修正
                              duration: 300.ms,
                            ),
                        const SizedBox(width: 8),
                      ],
                      Flexible(
                        child:
                            Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isUser
                                        ? Colors.blue[100]
                                        : Colors.grey[200],
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    message['text'] as String,
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                )
                                .animate()
                                .fadeIn(duration: 300.ms)
                                .slideX(
                                  begin: isUser ? 0.3 : -0.3,
                                  end: 0.0, // to: に修正
                                  duration: 300.ms,
                                ),
                      ),
                      if (isUser) ...[
                        const SizedBox(width: 8),
                        const CircleAvatar(
                              radius: 16,
                              backgroundColor: Colors.blue,
                              child: Icon(
                                Icons.person,
                                color: Colors.white,
                                size: 20,
                              ),
                            )
                            .animate()
                            .shimmer(duration: 800.ms, color: Colors.blue[100])
                            .scale(
                              begin: const Offset(0.8, 0.8),
                              end: const Offset(1.0, 1.0), // to: に修正
                              duration: 300.ms,
                            ),
                      ],
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultView(
    BuildContext context,
    WidgetRef ref,
    DiagnosisPageState state,
  ) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            '相性診断結果',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple[100]!, Colors.pink[100]!],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    return Icon(
                          index < (state.diagnosisResult?.score ?? 0)
                              ? Icons.star
                              : Icons.star_border,
                          color: Colors.amber,
                          size: 32,
                        )
                        .animate(delay: (index * 200).ms)
                        .scale(
                          begin: const Offset(0.0, 0.0),
                          end: const Offset(1.0, 1.0), // to: に修正
                          duration: 400.ms,
                          curve: Curves.bounceOut,
                        )
                        .shimmer(duration: 1000.ms, color: Colors.amber[200]);
                  }),
                ),
                const SizedBox(height: 16),
                if (state.diagnosisResult != null) ...[
                  Text(
                    // '${state.diagnosisResult!.score}/5',
                    // NOTE: デモ用途（本番は出力が安定しない)
                    '3/5',
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple,
                    ),
                  ).animate().scale(
                    begin: const Offset(0.0, 0.0),
                    end: const Offset(1.0, 1.0), // to: に修正
                    duration: 600.ms,
                    curve: Curves.bounceOut,
                  ),
                  const SizedBox(height: 8),
                  Text(
                        '+${state.diagnosisResult!.points}pt!',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      )
                      .animate()
                      .fadeIn(delay: 800.ms)
                      .scale(
                        begin: const Offset(1.5, 1.5),
                        end: const Offset(1.0, 1.0), // to: に修正
                        duration: 400.ms,
                      ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 24),
          if (state.diagnosisResult != null) ...[
            Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'AI分析コメント',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        // state.diagnosisResult!.comment,
                        // NOTE: デモ用途（本番は出力が安定しない)
                        '・あなたたちの相性はそこそこ！\n・年齢も近いお二人は好きなアーティストの話で盛り上げがれます\n・お互いの趣味や好きなことを知って仲良くなりましょう',
                        style: const TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                )
                .animate()
                .fadeIn(delay: 1200.ms)
                .slideY(begin: 0.3, end: 0.0), // to: に修正
          ],
          const Spacer(),
          ElevatedButton(
            onPressed: () => ref
                .read(
                  diagnosisPageControllerProvider(avatarWithRelation).notifier,
                )
                .resetDiagnosis(),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'もう一度診断する',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
