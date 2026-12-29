import 'package:flutter/material.dart';
import 'panier.dart';
import 'panier_page.dart';

class ProduitPage extends StatefulWidget {
  final String titre;
  final num prix;
  final String image;
  final int stock;

  const ProduitPage({
    super.key,
    required this.titre,
    required this.prix,
    required this.image,
    required this.stock,
  });

  @override
  State<ProduitPage> createState() => _ProduitPageState();
}

class _ProduitPageState extends State<ProduitPage> {
  int quantite = 1;

  @override
  Widget build(BuildContext context) {
    final total = quantite * widget.prix;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Produit'),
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.network(
              widget.image,
              height: 220,
              fit: BoxFit.contain,
              webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
            ),
            const SizedBox(height: 20),
            Text(
              widget.titre,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              '${widget.prix} USD',
              style: const TextStyle(
                fontSize: 20,
                color: Colors.indigo,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Stock : ${widget.stock}',
              style: const TextStyle(fontSize: 15, color: Colors.grey),
            ),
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
              'Total : ${total.toStringAsFixed(2)} USD',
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
                        '$quantite × ${widget.titre} ajouté(s) au panier',
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Ajouter au panier'),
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
                    MaterialPageRoute(builder: (_) => const PanierPage()),
                  );
                },
                icon: const Icon(Icons.payment),
                label: const Text('Acheter maintenant'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
