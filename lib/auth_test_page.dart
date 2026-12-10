import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'features/auth/data/models/auth_user_mapper.dart';

class AuthTestPage extends StatelessWidget {
  const AuthTestPage({super.key});

  void checkCurrentUser() {
    final supabase = Supabase.instance.client;

    final supabaseUser = supabase.auth.currentUser;

    if (supabaseUser == null) {
      debugPrint('No user logged in');
      return;
    }

    final authUser = supabaseUser.toAuthUser();

    debugPrint('User ID: ${authUser.uuid}');
    debugPrint('Email: ${authUser.email}');
    debugPrint('Verified: ${authUser.emailVerified}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Auth Test'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: checkCurrentUser,
          child: const Text('Check current user'),
        ),
      ),
    );
  }
}
