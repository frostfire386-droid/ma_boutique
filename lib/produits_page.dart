import 'package:flutter/material.dart';
import 'api.dart';
import 'panier_page.dart';
import 'produit_page.dart';

class ProduitsPage extends StatefulWidget {
  const ProduitsPage({super.key});

  @override
  State<ProduitsPage> createState() => _ProduitsPageState();
}

class _ProduitsPageState extends State<ProduitsPage> {
  late Future<List<dynamic>> _produitsFuture;
  final TextEditingController _rechercheController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _produitsFuture = chargerProduits();
  }

  @override
  void dispose() {
    _rechercheController.dispose();
    super.dispose();
  }

  Future<void> _rafraichir() async {
    setState(() {
      _produitsFuture = chargerProduits(_rechercheController.text);
    });
    await _produitsFuture;
  }

  void _rechercher() {
    setState(() {
      _produitsFuture = chargerProduits(_rechercheController.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Produits'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            tooltip: 'Panier',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PanierPage()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _rechercheController,
              onSubmitted: (_) => _rechercher(),
              decoration: InputDecoration(
                hintText: 'Rechercher un produit...',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _rechercheController.clear();
                    _rechercher();
                  },
                ),
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<dynamic>>(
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
          ),
        ],
      ),
    );
  }
}
