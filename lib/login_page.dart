import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_settings.dart';
import 'home_page.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController nomController = TextEditingController();
  final TextEditingController mdpController = TextEditingController();

  @override
  void dispose() {
    nomController.dispose();
    mdpController.dispose();
    super.dispose();
  }

  Future<void> _seConnecter() async {
    final nom = nomController.text.trim();
    final mdp = mdpController.text.trim();

    if (nom.isEmpty || mdp.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(appSettings.t('fill_all'))),
      );
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final comptesJson = prefs.getString('comptes') ?? '{}';
    final Map<String, dynamic> comptes = jsonDecode(comptesJson);

    if (!comptes.containsKey(nom) || comptes[nom] != mdp) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(appSettings.t('invalid_credentials'))),
      );
      return;
    }

    await prefs.setBool('connecte', true);
    await prefs.setString('nom', nom);

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    AppSettingsProvider.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(appSettings.t('login')),
        actions: [
          IconButton(
            icon: Icon(
              appSettings.themeMode == ThemeMode.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: appSettings.toggleTheme,
          ),
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: appSettings.toggleLang,
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset('assets/logo.png', height: 96),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      appSettings.t('app_title'),
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      appSettings.t('login_subtitle'),
                      style: TextStyle(color: Theme.of(context).hintColor),
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: nomController,
                      decoration: InputDecoration(
                        labelText: appSettings.t('username'),
                        prefixIcon: const Icon(Icons.person),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: mdpController,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: appSettings.t('password'),
                        prefixIcon: const Icon(Icons.lock),
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _seConnecter,
                        child: Text(appSettings.t('sign_in')),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const RegisterPage(),
                          ),
                        );
                      },
                      child: Text(appSettings.t('create_account')),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
