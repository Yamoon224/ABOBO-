import 'package:flutter/material.dart';
import 'package:abobo/mobile_app/widgets/empty_state.dart';

class Favorite extends StatefulWidget {
  const Favorite({super.key});
  @override
  State<Favorite> createState() => _FavoriteState();
}

class _FavoriteState extends State<Favorite> {
  // Simulez une liste de favoris. Mettez-la à vide pour voir l'état vide.
  final List<String> _favorites = ['Maillot Homme Domicile'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favoris')),
      body: _favorites.isEmpty
          ? const EmptyState(
        icon: Icons.bookmark_border,
        message: 'Aucun favoris',
      )
          : ListView.builder(
        itemCount: _favorites.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Image.asset('assets/images/maillot.png', width: 50),
            title: Text(_favorites[index]),
            subtitle: const Text('10.000 FCFA'),
            trailing: IconButton(
              icon: Icon(Icons.delete_outline, color: Colors.grey.shade600),
              onPressed: () {
                setState(() {
                  _favorites.removeAt(index);
                });
              },
            ),
          );
        },
      ),
    );
  }
}