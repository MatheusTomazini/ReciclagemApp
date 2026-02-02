import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/auth_viewmodel.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authViewModel = Provider.of<AuthViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email'),
              keyboardType: TextInputType.emailAddress,
            ),
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(labelText: 'Senha'),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            if (authViewModel.isLoading) const CircularProgressIndicator(),
            if (authViewModel.errorMessage != null)
              Text(authViewModel.errorMessage!, style: const TextStyle(color: Colors.red)),
            ElevatedButton(
              onPressed: authViewModel.isLoading
                  ? null
                  : () async {
                      final success = await authViewModel.signIn(
                        _emailController.text,
                        _passwordController.text,
                      );
                      if (success && mounted) {
                        Navigator.pushReplacementNamed(context, '/home');
                      }
                    },
              child: const Text('Entrar'),
            ),
            TextButton(
              onPressed: () => _showSignUpDialog(context),
              child: const Text('Cadastrar'),
            ),
          ],
        ),
      ),
    );
  }

  void _showSignUpDialog(BuildContext context) {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cadastro'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Nome'),
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
              keyboardType: TextInputType.emailAddress,
            ),
            TextField(
              controller: passwordController,
              decoration: const InputDecoration(labelText: 'Senha'),
              obscureText: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () async {
              final authViewModel = Provider.of<AuthViewModel>(context, listen: false);
              final success = await authViewModel.signUp(
                emailController.text,
                passwordController.text,
                nameController.text,
              );
              if (success && mounted) {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/home');
              }
            },
            child: const Text('Cadastrar'),
          ),
        ],
      ),
    );
  }
}