import 'dart:async';
import 'package:easymeals/features/auth/auth_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginViewModel extends AsyncNotifier<void> {

  @override
  FutureOr<void> build() {
  }

  Future<void> login(String email, String password) async {

    if (state.isLoading) return;

    try{
      state = const AsyncLoading();
      final repository = ref.read(authRepositoryProvider);

      await repository.signIn(email, password);

      state = AsyncData(null);
    } catch(error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }
}