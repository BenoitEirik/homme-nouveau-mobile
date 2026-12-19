import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:homme_nouveau/core/theme.dart';
import 'package:homme_nouveau/screens/main_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const MainScreen()),
    );
  }

  void _skip() {
    _login();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _skip,
                  child: const Text(
                    'Plus tard',
                    style: TextStyle(color: AppColors.text),
                  ),
                ),
              ),
              const Spacer(flex: 2),
              Image.asset(
                'assets/images/logo_splash.png',
                width: 160,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 48),
              ShadInput(
                controller: _identifierController,
                placeholder: const Text('Identifiant'),
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
              ShadInput(
                controller: _passwordController,
                placeholder: const Text('Mot de passe'),
                obscureText: true,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _login(),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ShadButton(
                  onPressed: _login,
                  child: const Text('Connexion'),
                ),
              ),
              const Spacer(flex: 3),
              TextButton(
                onPressed: () {},
                child: const Text(
                  "S'abonner",
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 15,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
