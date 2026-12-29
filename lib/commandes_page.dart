import 'package:flutter/material.dart';
import 'app_settings.dart';
import 'commandes.dart';

class CommandesPage extends StatefulWidget {
  const CommandesPage({super.key});

  @override
  State<CommandesPage> createState() => _CommandesPageState();
}

class _CommandesPageState extends State<CommandesPage> {
  List<Map<String, dynamic>> _commandes = [];

  @override
  void initState() {
    super.initState();
    _charger();
  }

  Future<void> _charger() async {
    final list = await chargerCommandes();
    setState(() {
      _commandes = list;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(appSettings.t('orders'))),
      body: _commandes.isEmpty
          ? Center(
              child: Text(
                appSettings.t('no_orders'),
                style: TextStyle(
                  fontSize: 18,
                  color: Theme.of(context).hintColor,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _commandes.length,
              itemBuilder: (context, index) {
                final cmd = _commandes[index];
                final List<dynamic> items = cmd['items'] ?? [];
                final num total = cmd['total'] ?? 0;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              cmd['date'] ?? '',
                              style: TextStyle(
                                color: Theme.of(context).hintColor,
                                fontSize: 13,
                              ),
                            ),
                            Text(
                              '${total.toStringAsFixed(2)} USD',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 16),
                        ...items.map(
                          (item) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 2),
                            child: Text('• $item'),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
