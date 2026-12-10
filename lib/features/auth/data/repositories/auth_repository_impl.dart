import 'package:easymeals/features/auth/data/models/auth_user.dart';
import 'package:easymeals/features/auth/data/models/auth_user_mapper.dart';
import 'package:easymeals/features/auth/data/repositories/auth_repository.dart';
import 'package:easymeals/features/auth/data/services/supabase_auth_service.dart';

class AuthRepositoryImpl implements AuthRepository {
  final SupabaseAuthService _authService;

  AuthRepositoryImpl(this._authService);

  @override
  Future<UserModel> signUp(String email, String password) async {
    final response = await _authService.signUp(email, password);
    final user = response.user;

    if (user == null) {
      throw Exception('Registration returned no user');
    }

    return user.toAuthUser();
  }

  @override
  Future<UserModel> signIn(String email, String password) async {
    final response = await _authService.signIn(email, password);
    
    final user = response.user;

    if (user == null) {
      throw Exception('Login returned no user');
    }

    return user.toAuthUser();

  }

}
