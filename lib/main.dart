import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home_page.dart';
import 'login_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final bool connecte = prefs.getBool('connecte') ?? false;

  runApp(MyApp(connecte: connecte));
}

class MyApp extends StatelessWidget {
  final bool connecte;

  const MyApp({super.key, required this.connecte});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ma Boutique',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: connecte ? const HomePage() : const LoginPage(),
    );
  }
}
