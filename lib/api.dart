import 'dart:convert';
import 'package:http/http.dart' as http;

Future<List<dynamic>> chargerProduits([String recherche = '']) async {
  final uri = recherche.trim().isEmpty
      ? Uri.parse('https://dummyjson.com/products?limit=20')
      : Uri.parse(
          'https://dummyjson.com/products/search?q=${Uri.encodeComponent(recherche.trim())}',
        );

  final reponse = await http.get(uri);

  if (reponse.statusCode == 200) {
    final donnees = jsonDecode(reponse.body);
    return donnees['products'];
  } else {
    throw Exception('Erreur lors du chargement des produits');
  }
}
