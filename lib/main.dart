import 'package:easymeals/auth_test_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  await Supabase.initialize(
    url: 'https://kyxgscgaomcgjeltufns.supabase.co',
    publishableKey: 'sb_publishable_GY1rQ824XvT2fMnYGUs7-g_UB7Ssxod',
  );
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

final supabase = Supabase.instance.client;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const AuthTestPage(),);
  }
}
