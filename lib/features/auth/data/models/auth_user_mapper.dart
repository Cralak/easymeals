import 'package:supabase_flutter/supabase_flutter.dart';

import 'auth_user.dart';

extension AuthUserMapper on User {
  UserModel toAuthUser() {
    return UserModel(
      uuid: id,
      email: email,
      emailVerified: emailConfirmedAt ?? "",
    );
  }
}
