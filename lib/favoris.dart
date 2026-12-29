import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

Future<List<Map<String, dynamic>>> chargerFavoris() async {
  final prefs = await SharedPreferences.getInstance();
  final jsonStr = prefs.getString('favoris') ?? '[]';
  final List<dynamic> list = jsonDecode(jsonStr);
  return list.cast<Map<String, dynamic>>();
}

Future<bool> estFavori(String titre) async {
  final favs = await chargerFavoris();
  return favs.any((item) => item['title'] == titre);
}

Future<void> toggleFavori(Map<String, dynamic> produit) async {
  final prefs = await SharedPreferences.getInstance();
  final favs = await chargerFavoris();
  final index = favs.indexWhere((item) => item['title'] == produit['title']);
  if (index != -1) {
    favs.removeAt(index);
  } else {
    favs.add({
      'title': produit['title'] ?? '',
      'price': produit['price'] ?? 0,
      'thumbnail': produit['thumbnail'] ?? '',
      'stock': produit['stock'] ?? 0,
      'description': produit['description'] ?? '',
      'brand': produit['brand'] ?? '',
    });
  }
  await prefs.setString('favoris', jsonEncode(favs));
}
