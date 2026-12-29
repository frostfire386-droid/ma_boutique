import 'package:flutter/material.dart';
import 'panier.dart';

class PanierPage extends StatefulWidget {
  const PanierPage({super.key});

  @override
  State<PanierPage> createState() => _PanierPageState();
}

class _PanierPageState extends State<PanierPage> {
  @override
  Widget build(BuildContext context) {
    final total = calculerTotalPanier();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Panier'),
        actions: [
          if (panier.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              tooltip: 'Vider le panier',
              onPressed: () {
                setState(() {
                  panier.clear();
                });
              },
            ),
        ],
      ),
      body: panier.isEmpty
          ? const Center(
              child: Text(
                'Votre panier est vide',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: panier.length,
                    itemBuilder: (context, index) {
                      final item = panier[index];
                      final sousTotal = item.prix * item.quantite;

                      return ListTile(
                        leading: Image.network(
                          item.image,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                          webHtmlElementStrategy:
                              WebHtmlElementStrategy.fallback,
                        ),
                        title: Text(item.titre),
                        subtitle: Text(
                          '${item.quantite} × ${item.prix} USD = ${sousTotal.toStringAsFixed(2)} USD',
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              panier.removeAt(index);
                            });
                          },
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.indigo.shade50,
                    border: const Border(
                      top: BorderSide(color: Colors.indigo, width: 0.5),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total :',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '${total.toStringAsFixed(2)} USD',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.indigo,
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
                                title: const Text('Confirmer le paiement'),
                                content: Text(
                                  'Montant total à payer : ${total.toStringAsFixed(2)} USD',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(ctx),
                                    child: const Text('Annuler'),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      Navigator.pop(ctx);
                                      setState(() {
                                        panier.clear();
                                      });
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Paiement effectué avec succès !',
                                          ),
                                        ),
                                      );
                                    },
                                    child: const Text('Payer'),
                                  ),
                                ],
                              ),
                            );
                          },
                          icon: const Icon(Icons.payment),
                          label: const Text('Commander et payer'),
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
