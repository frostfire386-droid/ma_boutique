import 'package:flutter/material.dart';
import 'app_settings.dart';
import 'commandes.dart';
import 'panier.dart';

class PanierPage extends StatefulWidget {
  const PanierPage({super.key});

  @override
  State<PanierPage> createState() => _PanierPageState();
}

class _PanierPageState extends State<PanierPage> {
  final TextEditingController _promoController = TextEditingController();
  bool _promoApplique = false;

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sousTotalGeneral = calculerTotalPanier();
    final total = _promoApplique ? sousTotalGeneral * 0.9 : sousTotalGeneral;

    return Scaffold(
      appBar: AppBar(
        title: Text(appSettings.t('cart')),
        actions: [
          if (panier.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              tooltip: appSettings.t('clear_cart'),
              onPressed: () {
                setState(() {
                  viderPanier();
                });
              },
            ),
        ],
      ),
      body: panier.isEmpty
          ? Center(
              child: Text(
                appSettings.t('empty_cart'),
                style: TextStyle(
                  fontSize: 18,
                  color: Theme.of(context).hintColor,
                ),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: panier.length,
                    itemBuilder: (context, index) {
                      final item = panier[index];
                      final sousTotal = item.prix * item.quantite;

                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              item.image,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                              webHtmlElementStrategy:
                                  WebHtmlElementStrategy.fallback,
                            ),
                          ),
                          title: Text(
                            item.titre,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            '${item.quantite} × ${item.prix} USD = ${sousTotal.toStringAsFixed(2)} USD',
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              setState(() {
                                supprimerDuPanier(index);
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _promoController,
                              decoration: InputDecoration(
                                hintText: appSettings.t('promo_code'),
                                isDense: true,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: () {
                              if (_promoController.text.trim().toUpperCase() ==
                                  'PROMO10') {
                                setState(() {
                                  _promoApplique = true;
                                });
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      appSettings.t('promo_applied'),
                                    ),
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      appSettings.t('promo_invalid'),
                                    ),
                                  ),
                                );
                              }
                            },
                            child: Text(appSettings.t('apply')),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${appSettings.t('total')} :',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '${total.toStringAsFixed(2)} USD',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                title: Text(appSettings.t('confirm_payment')),
                                content: Text(
                                  '${appSettings.t('total_to_pay')} : ${total.toStringAsFixed(2)} USD',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(ctx),
                                    child: Text(appSettings.t('cancel')),
                                  ),
                                  ElevatedButton(
                                    onPressed: () async {
                                      Navigator.pop(ctx);
                                      await enregistrerCommande(total, panier);
                                      setState(() {
                                        viderPanier();
                                      });
                                      if (!context.mounted) return;
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            appSettings.t('payment_success'),
                                          ),
                                        ),
                                      );
                                    },
                                    child: Text(appSettings.t('pay')),
                                  ),
                                ],
                              ),
                            );
                          },
                          icon: const Icon(Icons.payment),
                          label: Text(appSettings.t('order_pay')),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
