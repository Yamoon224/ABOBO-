import 'package:flutter/material.dart';
import 'package:abobo/mobile_app/app_theme.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Panier')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                _buildCartItem(),
                const SizedBox(height: 20),
                const Text('Adresse de livraison', style: TextStyle(fontWeight: FontWeight.bold)),
                ListTile(
                  title: const Text('Ajouter une adresse de livraison'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: (){},
                ),
              ],
            ),
          ),
          _buildOrderSummary(context),
        ],
      ),
    );
  }

  Widget _buildCartItem() {
    return Card( /* ... Implémentez la carte de l'article avec le stepper de quantité ... */ );
  }

  Widget _buildOrderSummary(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text('Commande', style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            _summaryRow('Montant de la commande', '10.000 FCFA'),
            _summaryRow('Frais de service', '--'),
            const Divider(),
            _summaryRow('Net à payer', '10.000 FCFA', isTotal: true),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Suivant'),
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 44)),
            )
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
          Text(value, style: TextStyle(fontWeight: isTotal ? FontWeight.bold : FontWeight.normal, color: isTotal ? AppTheme.primaryColor : Colors.black)),
        ],
      ),
    );
  }
}