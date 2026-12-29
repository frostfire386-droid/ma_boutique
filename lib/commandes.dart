import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'panier.dart';

Future<void> enregistrerCommande(num total, List<PanierItem> items) async {
  final prefs = await SharedPreferences.getInstance();
  final jsonStr = prefs.getString('commandes') ?? '[]';
  final List<dynamic> commandes = jsonDecode(jsonStr);

  commandes.insert(0, {
    'date': DateTime.now().toString().substring(0, 16),
    'total': total,
    'items': items
        .map((e) => '${e.quantite} × ${e.titre} (${e.prix} USD)')
        .toList(),
  });

  await prefs.setString('commandes', jsonEncode(commandes));
}

Future<List<Map<String, dynamic>>> chargerCommandes() async {
  final prefs = await SharedPreferences.getInstance();
  final jsonStr = prefs.getString('commandes') ?? '[]';
  final List<dynamic> list = jsonDecode(jsonStr);
  return list.cast<Map<String, dynamic>>();
}
