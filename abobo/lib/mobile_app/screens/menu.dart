import 'package:abobo/mobile_app/screens/favorite.dart';
import 'package:abobo/mobile_app/screens/shop.dart';
import 'package:abobo/mobile_app/screens/ticket.dart';
import 'package:flutter/material.dart';
import 'package:abobo/mobile_app/app_theme.dart';

class Menu extends StatelessWidget {
  const Menu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(padding: const EdgeInsets.all(8.0), child: Image.asset('assets/images/logo/pink.png')),
        title: const Text('Menu'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 20),
            _buildMenuItem(context, Icons.shopping_cart_outlined, 'Boutique en ligne', Shop()),
            _buildMenuItem(context, Icons.confirmation_number_outlined, 'Accès au tickets de réservation', Ticket()),
            _buildMenuItem(context, Icons.message_outlined, 'Messages'),
            _buildMenuItem(context, Icons.payment_outlined, 'Moyen de paiements'),
            _buildMenuItem(context, Icons.star_border, 'Favoris', Favorite()),
            _buildMenuItem(context, Icons.favorite_border, 'Soutenir le club'),
            _buildMenuItem(context, Icons.work_outline, 'Travailler avec nous'),
            _buildMenuItem(context, Icons.settings_outlined, 'Paramètres'),
            _buildMenuItem(context, Icons.info_outline, 'A Propos'),
            const SizedBox(height: 30),
            TextButton(
              onPressed: () {},
              child: const Text('Déconnexion', style: TextStyle(color: Colors.red, fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 30,
            backgroundImage: AssetImage('assets/images/profile_pic.png'),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('John Kevin', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Row(
                children: const [
                  Icon(Icons.star, color: AppTheme.accentColor, size: 16),
                  SizedBox(width: 4),
                  Text('0 Favoris', style: TextStyle(color: Colors.white70)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
      BuildContext context,
      IconData icon,
      String title, [
        Widget? page,
      ]) => ListTile(
    leading: Icon(icon, color: Colors.grey.shade700),
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
    onTap: () {
      if (page != null) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      } else {
        // Exemple : affiche un message si aucune page n’est fournie
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Pas encore disponible")),
        );
      }
    },
  );
}