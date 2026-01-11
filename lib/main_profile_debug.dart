/// プロフィール画面デバッグ用エントリーポイント
///
/// ログインなしでプロフィール画面をテストできます
///
/// 実行方法:
/// flutter run -t lib/main_profile_debug.dart
///
/// 表示内容:
/// - タブで「自分のプロフィール」と「他人のプロフィール」を切り替え可能
/// - モックデータが表示される
/// - ミッションでロックされた項目も表示される
library;

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:app/ui/pages/profile/profile_page.dart';
import 'package:app/ui/pages/profile_edit/profile_edit_page.dart';
import 'package:app/ui/pages/mission/mission_page.dart';
import 'package:app/data/repositories/profile_repository.dart';
import 'package:app/data/repositories/mock_profile_repository.dart';
import 'package:app/providers/current_user.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main() {
  runApp(
    ProviderScope(
      overrides: [
        // ProfileRepositoryをモックに差し替え
        profileRepositoryProvider.overrideWithValue(MockProfileRepository()),
        // currentUserProviderもモックに差し替え（自分のプロフィール表示用）
        currentUserProvider.overrideWith((ref) {
          return Future.value(_MockUser(uid: MockProfileRepository.myUserId));
        }),
      ],
      child: const ProfileDebugApp(),
    ),
  );
}

class ProfileDebugApp extends ConsumerWidget {
  const ProfileDebugApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Profile Debug',
      theme: ThemeData(primarySwatch: Colors.pink, useMaterial3: true),
      routerConfig: _router,
    );
  }
}

// デバッグ用のGoRouter設定
final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const ProfileDebugHome()),
    GoRoute(
      path: '/profile-edit',
      builder: (context, state) => const ProfileEditPage(),
    ),
    GoRoute(
      path: '/mission/:userId',
      builder: (context, state) =>
          MissionPage(userId: state.pathParameters['userId'] ?? ''),
    ),
  ],
);

class ProfileDebugHome extends StatefulWidget {
  const ProfileDebugHome({super.key});

  @override
  State<ProfileDebugHome> createState() => _ProfileDebugHomeState();
}

class _ProfileDebugHomeState extends State<ProfileDebugHome>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Debug'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: '自分のプロフィール'),
            Tab(text: '他人のプロフィール'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // 自分のプロフィール（userId = null）
          const ProfilePage(userId: null),

          // 他人のプロフィール（userId指定）
          ProfilePage(userId: MockProfileRepository.otherUserId),
        ],
      ),
    );
  }
}

/// モックのFirebaseユーザー
class _MockUser implements User {
  @override
  final String uid;

  _MockUser({required this.uid});

  // 以下、必須のインターフェース実装（使用しない）
  @override
  bool get emailVerified => true;

  @override
  bool get isAnonymous => false;

  @override
  UserMetadata get metadata => throw UnimplementedError();

  @override
  List<UserInfo> get providerData => [];

  @override
  String? get refreshToken => null;

  @override
  String? get tenantId => null;

  @override
  String? get displayName => 'Mock User';

  @override
  String? get email => 'mock@example.com';

  @override
  String? get phoneNumber => null;

  @override
  String? get photoURL => null;

  @override
  Future<void> delete() => throw UnimplementedError();

  @override
  Future<String> getIdToken([bool forceRefresh = false]) =>
      throw UnimplementedError();

  @override
  Future<IdTokenResult> getIdTokenResult([bool forceRefresh = false]) =>
      throw UnimplementedError();

  @override
  Future<UserCredential> linkWithCredential(AuthCredential credential) =>
      throw UnimplementedError();

  @override
  Future<ConfirmationResult> linkWithPhoneNumber(
    String phoneNumber, [
    RecaptchaVerifier? verifier,
  ]) => throw UnimplementedError();

  @override
  Future<UserCredential> linkWithProvider(AuthProvider provider) =>
      throw UnimplementedError();

  @override
  Future<UserCredential> reauthenticateWithCredential(
    AuthCredential credential,
  ) => throw UnimplementedError();

  @override
  Future<UserCredential> reauthenticateWithProvider(AuthProvider provider) =>
      throw UnimplementedError();

  @override
  Future<void> reload() => throw UnimplementedError();

  @override
  Future<void> sendEmailVerification([
    ActionCodeSettings? actionCodeSettings,
  ]) => throw UnimplementedError();

  @override
  Future<User> unlink(String providerId) => throw UnimplementedError();

  Future<void> updateEmail(
    String newEmail, [
    ActionCodeSettings? actionCodeSettings,
  ]) => throw UnimplementedError();

  @override
  Future<void> updatePassword(String newPassword) => throw UnimplementedError();

  @override
  Future<void> updatePhoneNumber(PhoneAuthCredential phoneCredential) =>
      throw UnimplementedError();

  @override
  Future<void> updateProfile({String? displayName, String? photoURL}) =>
      throw UnimplementedError();

  @override
  Future<void> updateDisplayName(String? displayName) =>
      throw UnimplementedError();

  @override
  Future<void> updatePhotoURL(String? photoURL) => throw UnimplementedError();

  @override
  Future<void> verifyBeforeUpdateEmail(
    String newEmail, [
    ActionCodeSettings? actionCodeSettings,
  ]) => throw UnimplementedError();

  @override
  MultiFactor get multiFactor => throw UnimplementedError();

  @override
  Future<UserCredential> linkWithPopup(AuthProvider provider) =>
      throw UnimplementedError();

  @override
  Future<UserCredential> linkWithRedirect(AuthProvider provider) =>
      throw UnimplementedError();

  @override
  Future<UserCredential> reauthenticateWithPopup(AuthProvider provider) =>
      throw UnimplementedError();

  @override
  Future<UserCredential> reauthenticateWithRedirect(AuthProvider provider) =>
      throw UnimplementedError();
}
