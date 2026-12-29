import 'dart:convert';
import 'package:http/http.dart' as http;

Future<List<dynamic>> chargerProduits([
  String recherche = '',
  String categorie = '',
]) async {
  final Uri uri;
  if (recherche.trim().isNotEmpty) {
    uri = Uri.parse(
      'https://dummyjson.com/products/search?q=${Uri.encodeComponent(recherche.trim())}',
    );
  } else if (categorie.isNotEmpty) {
    uri = Uri.parse(
      'https://dummyjson.com/products/category/${Uri.encodeComponent(categorie)}',
    );
  } else {
    uri = Uri.parse('https://dummyjson.com/products?limit=20');
  }

  final reponse = await http.get(uri);

  if (reponse.statusCode == 200) {
    final donnees = jsonDecode(reponse.body);
    return donnees['products'];
  } else {
    throw Exception('Erreur lors du chargement des produits');
  }
}
