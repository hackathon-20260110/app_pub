import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final authPageControllerProvider =
    AsyncNotifierProvider<AuthPageController, AuthPageState>(
      () => AuthPageController(),
    );

class AuthPageController extends AsyncNotifier<AuthPageState> {
  @override
  Future<AuthPageState> build() async {
    return AuthPageState.initial();
  }

  Future<void> signInWithGoogle() async {
    try {
      final googleSignIn = GoogleSignIn.instance;
      final googleUser = await googleSignIn.authenticate();
      final credential = GoogleAuthProvider.credential(
        idToken: googleUser.authentication.idToken,
      );
      await FirebaseAuth.instance.signInWithCredential(credential);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}

class AuthPageState {
  const AuthPageState();
  factory AuthPageState.initial() {
    return const AuthPageState();
  }
}
