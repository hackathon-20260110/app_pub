import 'package:app/data/models/responses/app_user_response.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/constants.dart';
import '../datasources/dio_provider.dart';
import '../models/app_user.dart';

class UserRepositoryException implements Exception {
  final String message;
  final dynamic cause;

  UserRepositoryException(this.message, [this.cause]);

  @override
  String toString() =>
      'UserRepositoryException: $message${cause != null ? " ($cause)" : ""}';
}

class CreateUserRequest {
  final String displayName;
  final String gender;
  final int age;
  final String bio;
  final String profileImageBase64;

  CreateUserRequest({
    required this.displayName,
    required this.gender,
    required this.age,
    required this.bio,
    required this.profileImageBase64,
  });

  Map<String, dynamic> toJson() {
    return {
      'display_name': displayName,
      'gender': gender,
      'age': age,
      'bio': bio,
      'profile_image_base64': profileImageBase64,
    };
  }
}

abstract interface class UserRepository {
  Future<AppUserResponse> getMe();
  Future<AppUser> createUser(CreateUserRequest request);
}

class UserRepositoryImpl implements UserRepository {
  final ApiClient client;
  UserRepositoryImpl({required this.client});

  @override
  Future<AppUserResponse> getMe() async {
    try {
      final path = '${Constants.apiEndpoint}/users/me';
      final resp = await client.get(path);
      return AppUserResponse.fromJson(resp);
    } catch (e) {
      debugPrint(e.toString());
      throw Exception(e);
    }
  }

  @override
  Future<AppUser> createUser(CreateUserRequest request) async {
    try {
      final path = '${Constants.apiEndpoint}/users';
      final resp = await client.post(path, data: request.toJson());
      return AppUser.fromJson(resp);
    } catch (e) {
      debugPrint(e.toString());
      throw Exception(e);
    }
  }
}

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepositoryImpl(client: ref.watch(apiClientProvider));
});
