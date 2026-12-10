
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class LoginView extends ConsumerStatefulWidget{
  const LoginView({super.key});

  @override
  ConsumerState<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends ConsumerState<LoginView> {
  void login() {}

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          children: [
            Text("Welcome back !"),
            TextField(),
            TextField(obscureText: true,),
            ElevatedButton(onPressed: null, child: Text("Login"),)
          ],
        ),
      )
    );
  }
}