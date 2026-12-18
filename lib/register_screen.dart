import 'package:flutter/material.dart';

import 'demo_auth.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  void register() {
    final username = usernameController.text.trim();
    final password = passwordController.text;
    String? error;
    if (username.length < 3) {
      error = 'Username must contain at least three characters.';
    } else if (username.toLowerCase() == 'admin') {
      error = 'The username admin is reserved.';
    } else if (password.length < 6) {
      error = 'Password must contain at least six characters.';
    } else if (confirmController.text != password) {
      error = 'Confirm Password must match Password.';
    }
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
      return;
    }
    DemoAuth.register(username, password);
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Registration complete. Please log in.')),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Register')),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(controller: usernameController,
                      decoration: const InputDecoration(labelText: 'Username', border: OutlineInputBorder())),
                  const SizedBox(height: 16),
                  TextField(controller: passwordController, obscureText: true,
                      decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder())),
                  const SizedBox(height: 16),
                  TextField(controller: confirmController, obscureText: true,
                      decoration: const InputDecoration(labelText: 'Confirm Password', border: OutlineInputBorder())),
                  const SizedBox(height: 20),
                  FilledButton(onPressed: register, child: const Text('Register')),
                ],
              ),
            ),
          ),
        ),
      );
}
