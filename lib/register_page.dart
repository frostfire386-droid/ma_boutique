import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_settings.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mdpController = TextEditingController();
  final TextEditingController confirmMdpController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    mdpController.dispose();
    confirmMdpController.dispose();
    super.dispose();
  }

  Future<void> _creerCompte() async {
    final email = emailController.text.trim();
    final mdp = mdpController.text.trim();
    final confirmMdp = confirmMdpController.text.trim();

    if (email.isEmpty || mdp.isEmpty || confirmMdp.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(appSettings.t('fill_all'))),
      );
      return;
    }

    if (mdp != confirmMdp) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(appSettings.t('passwords_no_match'))),
      );
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final comptesJson = prefs.getString('comptes') ?? '{}';
    final Map<String, dynamic> comptes = jsonDecode(comptesJson);

    if (comptes.containsKey(email)) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(appSettings.t('account_exists'))),
      );
      return;
    }

    comptes[email] = mdp;
    await prefs.setString('comptes', jsonEncode(comptes));

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(appSettings.t('account_created'))),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(appSettings.t('create_account'))),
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
                      child: Image.asset('assets/logo.png', height: 84),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      appSettings.t('register'),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: emailController,
                      decoration: InputDecoration(
                        labelText: appSettings.t('username'),
                        prefixIcon: const Icon(Icons.email),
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
                    const SizedBox(height: 16),
                    TextField(
                      controller: confirmMdpController,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: appSettings.t('confirm_password'),
                        prefixIcon: const Icon(Icons.lock_outline),
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _creerCompte,
                        child: Text(appSettings.t('create_the_account')),
                      ),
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
