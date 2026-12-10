import 'package:easymeals/features/auth/data/repositories/auth_repository.dart';
import 'package:easymeals/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:easymeals/features/auth/data/services/supabase_auth_service.dart';
import 'package:easymeals/features/auth/presentation/view_models/login_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authServiceProvider = Provider<SupabaseAuthService>((Ref ref) {
  return SupabaseAuthService();
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final service = ref.watch(authServiceProvider);

  return AuthRepositoryImpl(service);
});

final loginViewModelProvider = AsyncNotifierProvider<LoginViewModel, void>(
  LoginViewModel.new,
);