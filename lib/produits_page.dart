import 'package:flutter/material.dart';
import 'api.dart';
import 'app_settings.dart';
import 'panier.dart';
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
  String _categorie = '';
  String _tri = 'default';
  final List<String> _categories = [
    '',
    'smartphones',
    'laptops',
    'fragrances',
    'beauty',
  ];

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
      _produitsFuture =
          chargerProduits(_rechercheController.text, _categorie);
    });
    await _produitsFuture;
  }

  void _rechercher() {
    setState(() {
      _produitsFuture =
          chargerProduits(_rechercheController.text, _categorie);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(appSettings.t('products')),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort),
            tooltip: appSettings.t('sort'),
            onSelected: (value) {
              setState(() {
                _tri = value;
              });
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'default',
                child: Text(appSettings.t('sort_default')),
              ),
              PopupMenuItem(
                value: 'price_asc',
                child: Text(appSettings.t('sort_price_asc')),
              ),
              PopupMenuItem(
                value: 'price_desc',
                child: Text(appSettings.t('sort_price_desc')),
              ),
              PopupMenuItem(
                value: 'rating',
                child: Text(appSettings.t('sort_rating')),
              ),
            ],
          ),
          ValueListenableBuilder<int>(
            valueListenable: panierCount,
            builder: (context, count, _) {
              return IconButton(
                icon: Badge(
                  label: Text('$count'),
                  isLabelVisible: count > 0,
                  child: const Icon(Icons.shopping_cart),
                ),
                tooltip: appSettings.t('cart'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const PanierPage()),
                  );
                },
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
                hintText: appSettings.t('search_hint'),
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
          SizedBox(
            height: 44,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final cat = _categories[index];
                final label = cat.isEmpty
                    ? appSettings.t('all')
                    : cat[0].toUpperCase() + cat.substring(1);
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(label),
                    selected: _categorie == cat,
                    onSelected: (_) {
                      setState(() {
                        _categorie = cat;
                        _produitsFuture = chargerProduits(
                          _rechercheController.text,
                          _categorie,
                        );
                      });
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: FutureBuilder<List<dynamic>>(
              future: _produitsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      '${appSettings.t('error')} : ${snapshot.error}',
                    ),
                  );
                }

                final produits = List<dynamic>.from(snapshot.data ?? []);
                if (_tri == 'price_asc') {
                  produits.sort(
                    (a, b) => (a['price'] as num).compareTo(b['price'] as num),
                  );
                } else if (_tri == 'price_desc') {
                  produits.sort(
                    (a, b) => (b['price'] as num).compareTo(a['price'] as num),
                  );
                } else if (_tri == 'rating') {
                  produits.sort(
                    (a, b) =>
                        (b['rating'] as num).compareTo(a['rating'] as num),
                  );
                }

                return RefreshIndicator(
                  onRefresh: _rafraichir,
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    itemCount: produits.length,
                    itemBuilder: (context, index) {
                      final produit = produits[index];
                      final String titre = produit['title'] ?? '';
                      final num prix = produit['price'] ?? 0;
                      final String image = produit['thumbnail'] ?? '';
                      final int stock = produit['stock'] ?? 0;
                      final num rating = produit['rating'] ?? 0;

                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(10),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              image,
                              width: 56,
                              height: 56,
                              fit: BoxFit.cover,
                              webHtmlElementStrategy:
                                  WebHtmlElementStrategy.fallback,
                            ),
                          ),
                          title: Text(
                            titre,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              '$prix USD',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 18,
                              ),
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
                                  description: produit['description'] ?? '',
                                  brand: produit['brand'] ?? '',
                                  images: List<String>.from(
                                    produit['images'] ?? [],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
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
