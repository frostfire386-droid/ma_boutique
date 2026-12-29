import 'package:flutter/material.dart';
import 'app_settings.dart';
import 'favoris.dart';
import 'panier.dart';
import 'panier_page.dart';

class ProduitPage extends StatefulWidget {
  final String titre;
  final num prix;
  final String image;
  final int stock;
  final String description;
  final String brand;
  final List<String> images;

  const ProduitPage({
    super.key,
    required this.titre,
    required this.prix,
    required this.image,
    required this.stock,
    this.description = '',
    this.brand = '',
    this.images = const [],
  });

  @override
  State<ProduitPage> createState() => _ProduitPageState();
}

class _ProduitPageState extends State<ProduitPage> {
  int quantite = 1;
  bool _isFav = false;

  @override
  void initState() {
    super.initState();
    _checkFav();
  }

  Future<void> _checkFav() async {
    final fav = await estFavori(widget.titre);
    if (mounted) {
      setState(() {
        _isFav = fav;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final total = quantite * widget.prix;

    return Scaffold(
      appBar: AppBar(
        title: Text(appSettings.t('product')),
        actions: [
          IconButton(
            icon: Icon(
              _isFav ? Icons.favorite : Icons.favorite_border,
              color: _isFav ? Colors.red : null,
            ),
            onPressed: () async {
              await toggleFavori({
                'title': widget.titre,
                'price': widget.prix,
                'thumbnail': widget.image,
                'stock': widget.stock,
                'description': widget.description,
                'brand': widget.brand,
              });
              _checkFav();
            },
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 220,
                      child: widget.images.isNotEmpty
                          ? PageView.builder(
                              itemCount: widget.images.length,
                              itemBuilder: (context, index) {
                                return ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Image.network(
                                    widget.images[index],
                                    fit: BoxFit.contain,
                                    webHtmlElementStrategy:
                                        WebHtmlElementStrategy.fallback,
                                  ),
                                );
                              },
                            )
                          : ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.network(
                                widget.image,
                                height: 220,
                                fit: BoxFit.contain,
                                webHtmlElementStrategy:
                                    WebHtmlElementStrategy.fallback,
                              ),
                            ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      widget.titre,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${widget.prix} USD',
                      style: TextStyle(
                        fontSize: 20,
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${appSettings.t('stock')} : ${widget.stock}',
                      style: TextStyle(
                        fontSize: 15,
                        color: Theme.of(context).hintColor,
                      ),
                    ),
                    if (widget.brand.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        '${appSettings.t('brand')} : ${widget.brand}',
                        style: TextStyle(
                          fontSize: 14,
                          color: Theme.of(context).hintColor,
                        ),
                      ),
                    ],
                    if (widget.description.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(
                        widget.description,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: Theme.of(context).hintColor,
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton.outlined(
                          onPressed: quantite > 1
                              ? () {
                                  setState(() {
                                    quantite--;
                                  });
                                }
                              : null,
                          icon: const Icon(Icons.remove),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            '$quantite',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        IconButton.outlined(
                          onPressed: quantite < widget.stock
                              ? () {
                                  setState(() {
                                    quantite++;
                                  });
                                }
                              : null,
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      '${appSettings.t('total')} : ${total.toStringAsFixed(2)} USD',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          ajouterAuPanier(
                            titre: widget.titre,
                            prix: widget.prix,
                            image: widget.image,
                            quantite: quantite,
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '$quantite × ${widget.titre} ${appSettings.t('added_to_cart')}',
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.add_shopping_cart),
                        label: Text(appSettings.t('add_to_cart')),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          ajouterAuPanier(
                            titre: widget.titre,
                            prix: widget.prix,
                            image: widget.image,
                            quantite: quantite,
                          );
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const PanierPage(),
                            ),
                          );
                        },
                        icon: const Icon(Icons.payment),
                        label: Text(appSettings.t('buy_now')),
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
