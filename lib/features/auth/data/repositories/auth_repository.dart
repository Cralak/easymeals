import 'package:easymeals/features/auth/data/models/auth_user.dart';

abstract class AuthRepository {
  Future<UserModel> signUp(String email, String password);

  Future<UserModel> signIn(String email, String password);
}