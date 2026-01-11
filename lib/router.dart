import 'package:app/providers/current_user.dart';
import 'package:app/ui/components/loading_screen.dart';
import 'package:app/ui/components/main_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'data/models/avatar_with_relation.dart';
import 'providers/app_user.dart';
import 'ui/pages/auth/auth_page.dart';
import 'ui/pages/avatar_chat/avatar_chat_page.dart';
import 'ui/pages/chat/chat_page.dart';
import 'ui/pages/chat_list/chat_list_page.dart';
import 'ui/pages/debug/chat_debug_page.dart';
import 'ui/pages/debug/debug_page.dart';
import 'ui/pages/home/home_page.dart';
import 'ui/pages/mission/mission_page.dart';
import 'ui/pages/onboarding/onboarding_page.dart';
import 'ui/pages/profile/profile_page.dart';
import 'ui/pages/profile_edit/profile_edit_page.dart';
import 'ui/pages/settings/setting_page.dart';
import 'ui/pages/diagnosis/diagnosis_page.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      // ボトムナビゲーション付きシェル
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainScaffold(navigationShell: navigationShell);
        },
        branches: [
          // ホームタブ (index 0)
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/', builder: (context, state) => const HomePage()),
            ],
          ),
          // チャット一覧タブ (index 1)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/chat-list',
                builder: (context, state) => const ChatListPage(),
              ),
            ],
          ),
          // プロフィールタブ (index 2)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/my-profile',
                builder: (context, state) => ProfilePage(userId: null),
              ),
            ],
          ),
        ],
      ),

      // シェル外のルート（フルスクリーン表示）
      GoRoute(
        path: '/mission/:userId',
        builder: (context, state) =>
            MissionPage(userId: state.pathParameters['userId'] ?? ''),
      ),
      GoRoute(
        path: '/diagnosis',
        builder: (context, state) => DiagnosisPage(
          avatarWithRelation: state.extra as AvatarWithRelation,
        ),
      ),
      GoRoute(
        path: '/chat/:avatarId',
        builder: (context, state) =>
            ChatPage(avatarId: state.pathParameters['avatarId'] ?? ''),
      ),
      GoRoute(
        path: '/avatar-chat/:avatarId',
        builder: (context, state) => AvatarChatPage(
          avatarId: state.pathParameters['avatarId']!,
          avatar: state.extra as AvatarWithRelation,
        ),
      ),
      GoRoute(
        path: '/profile/:userId',
        builder: (context, state) =>
            ProfilePage(userId: state.pathParameters['userId'] ?? ''),
      ),
      GoRoute(
        path: '/profile-edit',
        builder: (context, state) => const ProfileEditPage(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingPage(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(path: '/auth', builder: (context, state) => const AuthPage()),
      GoRoute(path: '/debug', builder: (context, state) => const DebugPage()),
      GoRoute(
        path: '/debug/chat',
        builder: (context, state) => const ChatDebugPage(),
      ),
      GoRoute(path: '/license', builder: (context, state) => LicensePage()),
      GoRoute(
        path: '/loading',
        builder: (context, state) => const LoadingScreen(),
      ),
    ],
    redirect: (context, state) {
      // 認証状態による遷移
      final user = ref.watch(currentUserProvider);
      switch (user) {
        case AsyncLoading():
          return '/loading';
        case AsyncError():
          return '/auth';
        case AsyncData(:final value):
          if (value == null) {
            return '/auth';
          }
      }

      // user登録状況による遷移
      final appUser = ref.watch(appUserProvider);
      switch (appUser) {
        case AsyncLoading():
          return '/loading';
        case AsyncError():
          return '/auth';
        case AsyncData(:final value):
          if (!value.onboardingCompleted) {
            return '/onboarding';
          }
          return null;
      }
    },
  );
});
