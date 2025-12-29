import 'package:flutter/material.dart';
import 'package:abobo/mobile_app/app_theme.dart';
import 'package:abobo/mobile_app/screens/cart.dart';

class Product extends StatefulWidget {
  const Product({super.key});
  @override
  State<Product> createState() => _ProductState();
}

class _ProductState extends State<Product> {
  String? _selectedSize;
  bool _isAddedToCart = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Maillot Homme Domicile A'),
        actions: [
          IconButton(onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CartScreen()));
          }, icon: const Icon(Icons.shopping_cart_outlined)),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                color: Colors.grey.shade100,
                child: Image.asset('assets/images/maillot.png'),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Maillot Homme Domicile A', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border, color: Colors.grey)),
                ],
              ),
              const Text('10.000 FCFA', style: TextStyle(fontSize: 22, color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              const Text('Taille', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                children: ['S', 'M', 'L', 'XL', '2XL'].map((size) {
                  return ChoiceChip(
                    label: Text(size),
                    selected: _selectedSize == size,
                    onSelected: (selected) => setState(() => _selectedSize = size),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              const Text('Description', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              const Text("The Nike Throwback Pullover Hoodie is made from premium French terry fabric that blends a performance feel with..."),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton.icon(
          onPressed: () => setState(() => _isAddedToCart = true),
          icon: const Icon(Icons.shopping_cart),
          label: const Text('Ajouté au panier'),
          style: ElevatedButton.styleFrom(
            backgroundColor: _isAddedToCart ? Colors.grey.shade800 : AppTheme.accentColor,
            foregroundColor: _isAddedToCart ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}