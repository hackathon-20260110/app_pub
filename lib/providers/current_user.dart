import 'package:firebase_auth/firebase_auth.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final currentUserProvider = FutureProvider<User?>((ref) async {
  final user = FirebaseAuth.instance.currentUser;
  return user;
});
