import 'package:flutter/material.dart';
import 'app_settings.dart';
import 'favoris.dart';
import 'produit_page.dart';

class FavorisPage extends StatefulWidget {
  const FavorisPage({super.key});

  @override
  State<FavorisPage> createState() => _FavorisPageState();
}

class _FavorisPageState extends State<FavorisPage> {
  List<Map<String, dynamic>> _favoris = [];

  @override
  void initState() {
    super.initState();
    _charger();
  }

  Future<void> _charger() async {
    final favs = await chargerFavoris();
    setState(() {
      _favoris = favs;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(appSettings.t('favorites'))),
      body: _favoris.isEmpty
          ? Center(
              child: Text(
                appSettings.t('no_favorites'),
                style: TextStyle(
                  fontSize: 18,
                  color: Theme.of(context).hintColor,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _favoris.length,
              itemBuilder: (context, index) {
                final p = _favoris[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        p['thumbnail'] ?? '',
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
                      ),
                    ),
                    title: Text(p['title'] ?? ''),
                    subtitle: Text('${p['price'] ?? 0} USD'),
                    trailing: IconButton(
                      icon: const Icon(Icons.favorite, color: Colors.red),
                      onPressed: () async {
                        await toggleFavori(p);
                        _charger();
                      },
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProduitPage(
                            titre: p['title'] ?? '',
                            prix: p['price'] ?? 0,
                            image: p['thumbnail'] ?? '',
                            stock: p['stock'] ?? 0,
                            description: p['description'] ?? '',
                            brand: p['brand'] ?? '',
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
