import 'package:flutter/material.dart';
import 'api.dart';
import 'produit_page.dart';

class ProduitsPage extends StatefulWidget {
  const ProduitsPage({super.key});

  @override
  State<ProduitsPage> createState() => _ProduitsPageState();
}

class _ProduitsPageState extends State<ProduitsPage> {
  late Future<List<dynamic>> _produitsFuture;

  @override
  void initState() {
    super.initState();
    _produitsFuture = chargerProduits();
  }

  Future<void> _rafraichir() async {
    setState(() {
      _produitsFuture = chargerProduits();
    });
    await _produitsFuture;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Produits'),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _produitsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Erreur : ${snapshot.error}'),
            );
          }

          final produits = snapshot.data ?? [];

          return RefreshIndicator(
            onRefresh: _rafraichir,
            child: ListView.builder(
              itemCount: produits.length,
              itemBuilder: (context, index) {
                final produit = produits[index];
                final String titre = produit['title'] ?? '';
                final num prix = produit['price'] ?? 0;
                final String image = produit['thumbnail'] ?? '';
                final int stock = produit['stock'] ?? 0;
                final num rating = produit['rating'] ?? 0;

                return ListTile(
                  leading: Image.network(
                    image,
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                    webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
                  ),
                  title: Text(titre),
                  subtitle: Text('$prix USD'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 18),
                      const SizedBox(width: 4),
                      Text(rating.toString()),
                    ],
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProduitPage(
                          titre: titre,
                          prix: prix,
                          image: image,
                          stock: stock,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
