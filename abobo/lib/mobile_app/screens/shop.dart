import 'package:flutter/material.dart';
import 'package:abobo/mobile_app/app_theme.dart';
import 'package:abobo/mobile_app/screens/product.dart'; // Écran de détail du produit

class Shop extends StatelessWidget {
  const Shop({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200.0,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('Store Officiel', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              background: Image.asset(
                'assets/images/team_photo.jpg', // Votre image d'équipe
                fit: BoxFit.cover,
                color: Colors.black.withOpacity(0.4),
                colorBlendMode: BlendMode.darken,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(decoration: InputDecoration(hintText: 'Recherche', prefixIcon: Icon(Icons.search), border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)))),
                  const SizedBox(height: 16),
                  _buildCategoryChips(),
                  const SizedBox(height: 16),
                  _buildCategoryCards(),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16.0),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.7,
              ),
              delegate: SliverChildBuilderDelegate(
                    (context, index) => _buildProductCard(context, index),
                childCount: 4, // Nombre de produits
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widgets de support pour cette page
  Widget _buildCategoryChips() => Row(/* ... */);
  Widget _buildCategoryCards() => Row(/* ... */);
  Widget _buildProductCard(BuildContext context, int index) {
    return GestureDetector(
      onTap: () =>Navigator.of(context).push(MaterialPageRoute(builder: (_) => const Product())),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
                color: Colors.grey.shade100,
                child: Image.asset('assets/images/maillot.png')
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Maillot Homme Domicile', style: TextStyle(fontWeight: FontWeight.w600)),
                  SizedBox(height: 4),
                  Text('10.000 FCFA', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}