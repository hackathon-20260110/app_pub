import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/theme.dart';
import '../../../data/models/avatar_with_relation.dart';
import '../../../providers/avatars_provider.dart';
import '../../components/loading_screen.dart';

class HomePage extends HookConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final avatarsAsync = ref.watch(avatarsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ホーム'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.push('/settings'),
          ),
          IconButton(
            icon: const Icon(Icons.bug_report),
            onPressed: () => context.push('/debug'),
          ),
        ],
      ),
      body: avatarsAsync.when(
        data: (avatars) => _AvatarGrid(avatars: avatars),
        loading: () => const LoadingScreen(),
        error: (error, stack) => _ErrorView(
          error: error,
          onRetry: () => ref.invalidate(avatarsProvider),
        ),
      ),
    );
  }
}

class _AvatarGrid extends StatelessWidget {
  final List<AvatarWithRelation> avatars;

  const _AvatarGrid({required this.avatars});

  @override
  Widget build(BuildContext context) {
    if (avatars.isEmpty) {
      return const Center(child: Text('アバターがいません'));
    }

    return RefreshIndicator(
      onRefresh: () async {
        // Pull-to-refresh
        final container = ProviderScope.containerOf(context);
        await container.read(avatarsProvider.notifier).refresh();
      },
      child: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.75,
        ),
        itemCount: avatars.length,
        itemBuilder: (context, index) {
          final avatarWithRelation = avatars[index];
          return _AvatarCard(avatarWithRelation: avatarWithRelation);
        },
      ),
    );
  }
}

class _AvatarCard extends StatelessWidget {
  final AvatarWithRelation avatarWithRelation;

  const _AvatarCard({required this.avatarWithRelation});

  @override
  Widget build(BuildContext context) {
    final avatar = avatarWithRelation.avatar;
    final displayName = avatarWithRelation.userDisplayName;
    final age = avatarWithRelation.userAge;
    final bio = avatarWithRelation.userBio;
    final matchingPoint = avatarWithRelation.relation?.matchingPoint ?? 0;

    return GestureDetector(
      onTap: () {
        context.push('/avatar-chat/${avatar.id}', extra: avatarWithRelation);
      },
      child: Stack(
        children: [
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Avatar image
                Expanded(
                  flex: 3,
                  child: Container(
                    decoration: BoxDecoration(color: Colors.grey[200]),
                    child: avatar.avatarIconUrl.isNotEmpty
                        ? Image.network(
                            avatar.avatarIconUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Center(
                                child: Icon(
                                  Icons.person,
                                  size: 48,
                                  color: Colors.grey,
                                ),
                              );
                            },
                          )
                        : const Center(
                            child: Icon(
                              Icons.person,
                              size: 48,
                              color: Colors.grey,
                            ),
                          ),
                  ),
                ),
                // Info section
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Name
                        Text(
                          displayName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        // Age and bio
                        Text(
                          '$age歳',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                        if (bio.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Expanded(
                            child: Text(
                              bio,
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey[500],
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                        const Spacer(),
                        // Matching point progress bar
                        _MatchingPointBar(matchingPoint: matchingPoint),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: IconButton(
              color: AppColors.coralRed,
              style: IconButton.styleFrom(
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
              icon: const Icon(Icons.auto_awesome_rounded, size: 24),
              onPressed: () {
                context.push('/diagnosis', extra: avatarWithRelation);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _MatchingPointBar extends StatelessWidget {
  final int matchingPoint;
  static const int maxPoint = 100;

  const _MatchingPointBar({required this.matchingPoint});

  @override
  Widget build(BuildContext context) {
    final progress = (matchingPoint / maxPoint).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Icon(Icons.favorite, size: 12, color: AppColors.coralRed),
            Text(
              '$matchingPoint pt',
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Container(
          height: 6,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(3),
            color: Colors.grey[200],
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: progress,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3),
                gradient: AppColors.primaryGradient,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ErrorView extends StatelessWidget {
  final Object error;
  final VoidCallback onRetry;

  const _ErrorView({required this.error, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.red),
          const SizedBox(height: 16),
          Text('エラーが発生しました', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(
            error.toString(),
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: onRetry, child: const Text('再試行')),
        ],
      ),
    );
  }
}
